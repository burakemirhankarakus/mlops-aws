data "aws_caller_identity" "cur" {}

# Artefaktlar için S3 bucket
resource "aws_s3_bucket" "artifacts" {
  bucket        = "${var.project}-artifacts-${data.aws_caller_identity.cur.account_id}-${var.region}"
  force_destroy = true
}

# Güvenli varsayılanlar
resource "aws_s3_bucket_ownership_controls" "owner" {
  bucket = aws_s3_bucket.artifacts.id
  rule { object_ownership = "BucketOwnerEnforced" }
}

resource "aws_s3_bucket_public_access_block" "pab" {
  bucket                  = aws_s3_bucket.artifacts.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}