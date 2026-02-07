output "orders_queue_url" {
  value = aws_sqs_queue.orders.id
}

output "orders_dlq_url" {
  value = aws_sqs_queue.orders_dlq.id
}
