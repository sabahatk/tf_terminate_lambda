resource "aws_cloudwatch_event_rule" "terminate_rule" {
  name        = "TerminateSchedule"
  description = "Terminate EC2 instances on a schedule"

  schedule_expression = "cron(20 17 * * ? *)"
}

resource "aws_cloudwatch_event_target" "lambda_target" {
  rule      = aws_cloudwatch_event_rule.terminate_rule.name
  target_id = "TerminateLambda"
  arn       = aws_lambda_function.terminate_lambda.arn
}

resource "aws_lambda_permission" "allow_eventbridge" {
  statement_id  = "AllowExecutionFromEventBridge"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.terminate_lambda.function_name
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.terminate_rule.arn
}