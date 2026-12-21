// Day 5 - RetailReviewsDB
// Run in MongoDB Compass: open the embedded mongosh and run this file's commands.
// If you already created the collection, skip the createCollection block.

use("RetailReviewsDB");

db.createCollection("reviews", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["reviewId", "sku", "customerName", "rating", "reviewText", "createdAt"],
      properties: {
        reviewId: { bsonType: "int", description: "Unique numeric review identifier" },
        sku: { bsonType: "string", minLength: 1 },
        customerName: { bsonType: "string", minLength: 1 },
        rating: { bsonType: "int", minimum: 1, maximum: 5 },
        reviewText: { bsonType: "string", minLength: 1 },
        createdAt: { bsonType: "date" },
        verifiedPurchase: { bsonType: "bool" }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

// Insert multiple product reviews.
db.reviews.insertMany([
  { reviewId: 1, sku: "SKU-101", customerName: "Anu", rating: 5, reviewText: "Fast performance and good quality.", createdAt: new Date("2026-12-01"), verifiedPurchase: true },
  { reviewId: 2, sku: "SKU-102", customerName: "Ravi", rating: 4, reviewText: "Comfortable mouse for daily use.", createdAt: new Date("2026-12-02"), verifiedPurchase: true },
  { reviewId: 3, sku: "SKU-103", customerName: "Meena", rating: 4, reviewText: "Keys feel good while typing.", createdAt: new Date("2026-12-03"), verifiedPurchase: false },
  { reviewId: 4, sku: "SKU-104", customerName: "Kiran", rating: 3, reviewText: "Works well but is a little noisy.", createdAt: new Date("2026-12-04"), verifiedPurchase: true },
  { reviewId: 5, sku: "SKU-105", customerName: "Divya", rating: 5, reviewText: "Very comfortable chair.", createdAt: new Date("2026-12-05"), verifiedPurchase: true },
  { reviewId: 6, sku: "SKU-106", customerName: "Arun", rating: 4, reviewText: "Useful cookware set.", createdAt: new Date("2026-12-06"), verifiedPurchase: false },
  { reviewId: 7, sku: "SKU-107", customerName: "Priya", rating: 5, reviewText: "Good paper quality.", createdAt: new Date("2026-12-07"), verifiedPurchase: true },
  { reviewId: 8, sku: "SKU-108", customerName: "Sanjay", rating: 4, reviewText: "Good for practice.", createdAt: new Date("2026-12-08"), verifiedPurchase: true },
  { reviewId: 9, sku: "SKU-110", customerName: "Lakshmi", rating: 2, reviewText: "Packaging can be improved.", createdAt: new Date("2026-12-09"), verifiedPurchase: false },
  { reviewId: 10, sku: "SKU-101", customerName: "Vijay", rating: 5, reviewText: "Battery life is impressive.", createdAt: new Date("2026-12-10"), verifiedPurchase: true }
]);

// Read: display all reviews.
db.reviews.find().sort({ reviewId: 1 });

// Read: find reviews for a particular product.
db.reviews.find({ sku: "SKU-101" });

// Update one review.
db.reviews.updateOne(
  { reviewId: 4 },
  { $set: { rating: 4, reviewText: "Works well; noise level is acceptable." } }
);

// Verify update.
db.reviews.find({ reviewId: 4 });

// Delete one review.
db.reviews.deleteOne({ reviewId: 9 });

// Verify deletion.
db.reviews.find({ reviewId: 9 });

// Final count.
db.reviews.countDocuments();
