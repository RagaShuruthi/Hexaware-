// MarketNest Stock Guard – MongoDB stock operations.
// Run on a replica set or sharded cluster for the multi-document transaction.
use("marketnest_store");

db.catalogItems.deleteMany({});
db.customerOrders.deleteMany({});

db.catalogItems.insertMany([
  { productId: 801, name: "Wireless Mouse", category: "Accessories", unitPrice: 850, stock: 24 },
  { productId: 803, name: "Bluetooth Speaker", category: "Home Audio", unitPrice: 3200, stock: 14 }
]);

// Single-document atomic stock change: update only when enough units exist.
// $inc is atomic for this one document.
const stockResult = db.catalogItems.updateOne(
  { productId: 801, stock: { $gte: 2 } },
  { $inc: { stock: -2 } }
);
if (stockResult.modifiedCount !== 1) {
  print("Stock reservation rejected: insufficient quantity.");
} else {
  print("Stock decremented atomically.");
}

// Multi-document operation: reserve stock and create an order together.
const session = db.getMongo().startSession();
const storeDb = session.getDatabase("marketnest_store");

try {
  session.startTransaction();

  const item = storeDb.catalogItems.findOne(
    { productId: 803, stock: { $gte: 1 } }
  );
  if (!item) throw new Error("Bluetooth Speaker is out of stock.");

  const changed = storeDb.catalogItems.updateOne(
    { productId: 803, stock: { $gte: 1 } },
    { $inc: { stock: -1 } }
  );
  if (changed.modifiedCount !== 1) throw new Error("Stock update lost a race.");

  storeDb.customerOrders.insertOne({
    orderRef: "MN-ORD-3001",
    customer: "Kavya Nair",
    lines: [
      { productId: 803, productName: item.name, quantity: 1, unitPrice: item.unitPrice }
    ],
    status: "CONFIRMED",
    createdAt: new Date()
  });

  session.commitTransaction();
  print("Order and stock change committed.");
} catch (error) {
  session.abortTransaction();
  print("Order cancelled and stock restored: " + error.message);
} finally {
  session.endSession();
}

db.catalogItems.find({}, { _id: 0 });
db.customerOrders.find({}, { _id: 0 });

// Use a single-document atomic update when the stock counter is the only state
// that must change. Use a multi-document transaction when stock, order header,
// and order lines live in separate documents and must commit/abort together.
// Transactions add coordination, conflict checking and latency overhead.
