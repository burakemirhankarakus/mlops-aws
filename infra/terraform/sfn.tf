resource "aws_sfn_state_machine" "pipeline" {
  name     = "${var.project}-pipeline"
  role_arn = aws_iam_role.sfn_role.arn

  definition = templatefile("${path.module}/sfn_definition.json.tpl", {
    preprocess_arn = aws_lambda_function.preprocess.arn
    train_arn      = aws_lambda_function.train.arn
    evaluate_arn   = aws_lambda_function.evaluate.arn
  })
}