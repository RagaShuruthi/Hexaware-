// SkyBridge Seat Control – MongoDB transaction.
// Run on a replica set or sharded cluster.
use("skybridge_ops");

db.flightSeats.deleteMany({});
db.travelerBookings.deleteMany({});

db.flightSeats.insertMany([
  { flightId: 720, seatCode: "12A", status: "OPEN", cabin: "ECONOMY" },
  { flightId: 720, seatCode: "12B", status: "OPEN", cabin: "ECONOMY" }
]);

const session = db.getMongo().startSession();
const bookingDb = session.getDatabase("skybridge_ops");

try {
  session.startTransaction();

  const seatUpdate = bookingDb.flightSeats.updateOne(
    { flightId: 720, seatCode: "12A", status: "OPEN" },
    { $set: { status: "RESERVED" } }
  );

  if (seatUpdate.modifiedCount !== 1) {
    throw new Error("Seat is already reserved or does not exist.");
  }

  bookingDb.travelerBookings.insertOne({
    bookingRef: "SB-BOOK-801",
    flightId: 720,
    seatCode: "12A",
    travelerId: 501,
    travelerName: "Nila Kumar",
    fareAmount: 6400,
    bookedAt: new Date()
  });

  session.commitTransaction();
  print("Booking and seat update committed.");
} catch (error) {
  session.abortTransaction();
  print("Booking rolled back: " + error.message);
} finally {
  session.endSession();
}

db.flightSeats.find({}, { _id: 0 });
db.travelerBookings.find({}, { _id: 0 });

// A second customer attempting the same seat will not match status: OPEN.
// The conditional update and transaction keep the seat document and booking
// document consistent. Transactions add coordination/latency overhead; a
// single-document atomic update is cheaper when all required state is in one
// document, but booking + seat data in separate documents needs a transaction.
