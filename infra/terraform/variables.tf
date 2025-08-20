variable "project" {
  type = string
  # örnek: mlops-aws
}

variable "region" {
  type    = string
  default = "eu-central-1"
}

variable "aws_profile" {
  type    = string
  default = "burak"
}