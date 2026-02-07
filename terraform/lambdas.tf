
resource "aws_lambda_function" "order_processor" {
  function_name = "tracknow-order-processor"
  runtime       = "nodejs20.x"
  handler       = "index.handler"
  role          = var.lab_role_arn
  filename      = "../lambdas/order-processor.zip"

  environment {
    variables = {
      ORDERS_QUEUE_URL = aws_sqs_queue.orders.id
    }
  }
}
resource "aws_lambda_function" "order_worker" {
  function_name = "tracknow-order-worker"
  runtime       = "nodejs20.x"
  handler       = "index.handler"
  role          = var.lab_role_arn
  filename      = "../lambdas/order-worker.zip"
}

resource "aws_lambda_event_source_mapping" "orders_consumer" {
  event_source_arn = aws_sqs_queue.orders.arn
  function_name    = aws_lambda_function.order_worker.arn
  batch_size       = 1
}
