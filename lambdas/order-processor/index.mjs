
import { SQSClient, SendMessageCommand } from "@aws-sdk/client-sqs";

const sqs = new SQSClient({});

export const handler = async (event) => {
  console.log("Order received:", event);

  const body = typeof event.body === "string"
    ? JSON.parse(event.body)
    : event.body;

  const command = new SendMessageCommand({
    QueueUrl: process.env.ORDERS_QUEUE_URL,
    MessageBody: JSON.stringify(body),
  });

  await sqs.send(command);

  return {
    statusCode: 201,
    body: JSON.stringify({ message: "Order queued" }),
  };
};
