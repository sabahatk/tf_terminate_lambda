variable "region" {
  type    = string
  default = "us-east-1"
}

variable "allow" {
  type    = string
  default = "Allow"
}

variable "principal_type" {
  type    = string
  default = "Service"
}

variable "principal_identifier" {
  type    = list(string)
  default = ["lambda.amazonaws.com"]
}

variable "actions" {
  type    = list(string)
  default = ["sts:AssumeRole"]
}

variable "lambda_terminate_role_name" {
  type    = string
  default = "terminate_iam_for_lambda"
}

variable "lambda_terminate_policy_name" {
  type    = string
  default = "lambda_terminate_policy"
}

locals {
  lambda_terminate_policy_code = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "ec2:DescribeInstances",
          "ec2:TerminateInstances"
        ]
        Resource = "*"
      }
    ]
  })

}

variable "archive_type" {
  type    = string
  default = "zip"
}

variable "terminate_output_path" {
  type    = string
  default = "lambda_function_terminate_src.zip"
}

variable "terminate_function_name" {
  type    = string
  default = "terminate_lambda_function"
}

variable "terminate_lambda_handler" {
  type    = string
  default = "lambda_terminate_instance.lambda_handler"
}

variable "lambda_runtime" {
  type    = string
  default = "python3.10"
}

variable "lambda_timeout" {
  type    = string
  default = "20"
}