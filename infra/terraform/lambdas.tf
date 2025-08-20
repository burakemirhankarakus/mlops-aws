data "archive_file" "preprocess_zip" {
  type        = "zip"
  source_dir  = "${path.module}/../../lambdas/preprocess"
  output_path = "${path.module}/preprocess.zip"
}

data "archive_file" "train_zip" {
  type        = "zip"
  source_dir  = "${path.module}/../../lambdas/train"
  output_path = "${path.module}/train.zip"
}

data "archive_file" "evaluate_zip" {
  type        = "zip"
  source_dir  = "${path.module}/../../lambdas/evaluate"
  output_path = "${path.module}/evaluate.zip"
}

resource "aws_lambda_function" "preprocess" {
  function_name    = "${var.project}-preprocess"
  role             = aws_iam_role.lambda_role.arn
  handler          = "app.handler"
  runtime          = "python3.11"
  filename         = data.archive_file.preprocess_zip.output_path
  source_code_hash = data.archive_file.preprocess_zip.output_base64sha256
  timeout          = 60

  environment {
    variables = { ARTIFACT_BUCKET = aws_s3_bucket.artifacts.bucket }
  }
}

resource "aws_lambda_function" "train" {
  function_name    = "${var.project}-train"
  role             = aws_iam_role.lambda_role.arn
  handler          = "app.handler"
  runtime          = "python3.11"
  filename         = data.archive_file.train_zip.output_path
  source_code_hash = data.archive_file.train_zip.output_base64sha256
  timeout          = 60

  environment {
    variables = { ARTIFACT_BUCKET = aws_s3_bucket.artifacts.bucket }
  }
}

resource "aws_lambda_function" "evaluate" {
  function_name    = "${var.project}-evaluate"
  role             = aws_iam_role.lambda_role.arn
  handler          = "app.handler"
  runtime          = "python3.11"
  filename         = data.archive_file.evaluate_zip.output_path
  source_code_hash = data.archive_file.evaluate_zip.output_base64sha256
  timeout          = 60

  environment {
    variables = { ARTIFACT_BUCKET = aws_s3_bucket.artifacts.bucket }
  }
}