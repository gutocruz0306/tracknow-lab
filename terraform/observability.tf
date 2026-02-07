resource "aws_cloudwatch_metric_alarm" "lambda_errors" {
  alarm_name          = "tracknow-order-worker-errors"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "Errors"
  namespace           = "AWS/Lambda"
  period              = 60
  statistic           = "Sum"
  threshold           = 0

  dimensions = {
    FunctionName = aws_lambda_function.order_worker.function_name
  }
}

resource "aws_cloudwatch_metric_alarm" "dlq_messages" {
  alarm_name          = "tracknow-dlq-messages"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "ApproximateNumberOfMessagesVisible"
  namespace           = "AWS/SQS"
  period              = 60
  statistic           = "Sum"
  threshold           = 0

  dimensions = {
    QueueName = aws_sqs_queue.orders_dlq.name
  }
}
resource "aws_cloudwatch_dashboard" "main" {
  dashboard_name = "tracknow-dashboard"

  dashboard_body = jsonencode({
    widgets = [
      {
        type = "metric",
        x = 0, y = 0, width = 12, height = 6,
        properties = {
          metrics = [
            [ "AWS/Lambda", "Invocations", "FunctionName", aws_lambda_function.order_worker.function_name ],
            [ ".", "Errors", ".", "." ]
          ],
          period = 60,
          stat = "Sum",
          region = "us-east-1",
          title = "Order Worker - Invocations & Errors"
        }
      },
      {
        type = "metric",
        x = 12, y = 0, width = 12, height = 6,
        properties = {
          metrics = [
            [ "AWS/SQS", "ApproximateNumberOfMessagesVisible", "QueueName", aws_sqs_queue.orders_dlq.name ]
          ],
          period = 60,
          stat = "Sum",
          region = "us-east-1",
          title = "DLQ Messages"
        }
      }
    ]
  })
}
