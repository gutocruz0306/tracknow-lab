resource "aws_sqs_queue" "orders_dlq" {
  name = "tracknow-orders-dlq"
}

resource "aws_sqs_queue" "orders" {
  name                      = "tracknow-orders-queue"
  visibility_timeout_seconds = 30

  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.orders_dlq.arn
    maxReceiveCount     = 3
  })
}
