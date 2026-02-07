export const handler = async (event) => {
  for (const record of event.Records) {
    const body = JSON.parse(record.body);

    console.log(JSON.stringify({
      level: "INFO",
      message: "Processing order",
      orderId: body.orderId
    }));

    if (body.fail === true) {
      console.log(JSON.stringify({
        level: "ERROR",
        message: "Simulated failure",
        orderId: body.orderId
      }));
      throw new Error("Simulated processing failure");
    }

    console.log(JSON.stringify({
      level: "INFO",
      message: "Order processed successfully",
      orderId: body.orderId
    }));
  }
};
console.log(JSON.stringify({
  _aws: {
    Timestamp: Date.now(),
    CloudWatchMetrics: [{
      Namespace: "TrackNow",
      Dimensions: [["Service"]],
      Metrics: [{
        Name: "OrdersProcessed",
        Unit: "Count"
      }]
    }]
  },
  Service: "OrderWorker",
  OrdersProcessed: 1
}));
export const handler = async (event) => {
  for (const record of event.Records) {
    const body = JSON.parse(record.body);

    console.log(JSON.stringify({
      level: "INFO",
      message: "Processing order",
      orderId: body.orderId
    }));

    if (body.fail === true) {
      console.log(JSON.stringify({
        level: "ERROR",
        message: "Simulated failure",
        orderId: body.orderId
      }));
      throw new Error("Simulated processing failure");
    }

    console.log(JSON.stringify({
      level: "INFO",
      message: "Order processed successfully",
      orderId: body.orderId
    }));
  }
};
console.log(JSON.stringify({
  _aws: {
    Timestamp: Date.now(),
    CloudWatchMetrics: [{
      Namespace: "TrackNow",
      Dimensions: [["Service"]],
      Metrics: [{
        Name: "OrdersProcessed",
        Unit: "Count"
      }]
    }]
  },
  Service: "OrderWorker",
  OrdersProcessed: 1
}));
