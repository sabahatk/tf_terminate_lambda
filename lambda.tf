data "aws_iam_policy_document" "terminate_assume_role" {
  statement {
    effect = var.allow

    principals {
      type        = var.principal_type
      identifiers = var.principal_identifier
    }

    actions = var.actions
  }
}

resource "aws_iam_role" "terminate_iam_for_lambda" {
  name               = var.lambda_terminate_role_name
  assume_role_policy = data.aws_iam_policy_document.terminate_assume_role.json
}

resource "aws_iam_role_policy" "lambda_terminate_policy" {
  name = var.lambda_terminate_policy_name
  role = aws_iam_role.terminate_iam_for_lambda.id

  policy = local.lambda_terminate_policy_code
}

data "archive_file" "terminate_lambda_src" {
  type        = var.archive_type
  source_file = "${path.module}/lambda_terminate_instance.py"
  output_path = var.terminate_output_path
}

resource "aws_lambda_function" "terminate_lambda" {
  filename      = var.terminate_output_path
  function_name = var.terminate_function_name
  role          = aws_iam_role.terminate_iam_for_lambda.arn
  handler       = var.terminate_lambda_handler

  source_code_hash = data.archive_file.terminate_lambda_src.output_base64sha256

  runtime = var.lambda_runtime
  timeout = var.lambda_timeout
}