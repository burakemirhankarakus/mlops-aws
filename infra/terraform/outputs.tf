output "artifact_bucket" {
  value = aws_s3_bucket.artifacts.bucket
}

output "sfn_arn" {
  value = aws_sfn_state_machine.pipeline.arn
}

output "lambda_preprocess_arn" {
  value = aws_lambda_function.preprocess.arn
}

output "lambda_train_arn" {
  value = aws_lambda_function.train.arn
}

output "lambda_evaluate_arn" {
  value = aws_lambda_function.evaluate.arn
}