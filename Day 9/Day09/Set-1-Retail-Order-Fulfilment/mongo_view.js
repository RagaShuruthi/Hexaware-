// Run in mongosh after selecting/creating the retail database.
db.orders.drop();
db.orders.insertMany([
  { orderId: 1001, status: "Pending", customerId: 1, amount: 1800 },
  { orderId: 1002, status: "Shipped", customerId: 2, amount: 450 },
  { orderId: 1003, status: "Pending", customerId: 1, amount: 900 },
  { orderId: 1004, status: "Delivered", customerId: 2, amount: 8500 }
]);

db.orders_summary_view.drop();
db.createView(
  "orders_summary_view",
  "orders",
  [
    { $group: {
        _id: "$status",
        orderCount: { $sum: 1 },
        totalOrderValue: { $sum: "$amount" }
    }},
    { $project: {
        _id: 0,
        status: "$_id",
        orderCount: 1,
        totalOrderValue: 1
    }},
    { $sort: { status: 1 } }
  ]
);

db.orders_summary_view.find();
