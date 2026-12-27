// Run in mongosh using the insurance database.
db.customerCommunications.drop();
db.customerCommunications.insertMany([
  { customerId: 101, type: "Complaint", status: "Unresolved", message: "Claim status update requested" },
  { customerId: 102, type: "Complaint", status: "Resolved", message: "Premium receipt issue" },
  { customerId: 101, type: "Query", status: "Unresolved", message: "Renewal premium query" },
  { customerId: 103, type: "Complaint", status: "Unresolved", message: "Policy document correction" }
]);

db.unresolved_complaints_view.drop();
db.createView(
  "unresolved_complaints_view",
  "customerCommunications",
  [
    { $match: { type: "Complaint", status: "Unresolved" } },
    { $project: { _id: 0, customerId: 1, type: 1, status: 1, message: 1 } }
  ]
);

db.unresolved_complaints_view.find();
