// ClearRoute Bank – MongoDB multi-document transfer.
// Run against a replica set or sharded cluster; multi-document transactions
// are not supported by a standalone mongod.
use("clearroute_bank");

db.accounts.deleteMany({});
db.transferAudit.deleteMany({});

db.accounts.insertMany([
  { accountId: 41001, holder: "Mira Shah", balance: 25000, status: "ACTIVE" },
  { accountId: 41002, holder: "Arun Das", balance: 12000, status: "ACTIVE" }
]);

const session = db.getMongo().startSession();
const bank = session.getDatabase("clearroute_bank");

try {
  session.startTransaction();

  const from = bank.accounts.findOne(
    { accountId: 41001, status: "ACTIVE", balance: { $gte: 3500 } }
  );
  const to = bank.accounts.findOne(
    { accountId: 41002, status: "ACTIVE" }
  );

  if (!from || !to) {
    throw new Error("Account unavailable or insufficient balance.");
  }

  const debit = bank.accounts.updateOne(
    { accountId: 41001, status: "ACTIVE", balance: { $gte: 3500 } },
    { $inc: { balance: -3500 } }
  );
  if (debit.modifiedCount !== 1) throw new Error("Debit was not applied.");

  const credit = bank.accounts.updateOne(
    { accountId: 41002, status: "ACTIVE" },
    { $inc: { balance: 3500 } }
  );
  if (credit.modifiedCount !== 1) throw new Error("Credit was not applied.");

  bank.transferAudit.insertOne({
    transferRef: "CR-MONGO-2001",
    fromAccount: 41001,
    toAccount: 41002,
    amount: 3500,
    createdAt: new Date()
  });

  session.commitTransaction();
  print("Transfer committed.");
} catch (error) {
  session.abortTransaction();
  print("Transfer aborted: " + error.message);
} finally {
  session.endSession();
}

db.accounts.find({}, { _id: 0 }).sort({ accountId: 1 });
db.transferAudit.find({}, { _id: 0 });

// Cost: multi-document transactions require coordination, transaction metadata,
// locks/conflict checks and oplog/replication work. They add latency and resource
// overhead compared with a single-document atomic update. Use them when the
// debit, credit and audit record must succeed or fail together.
