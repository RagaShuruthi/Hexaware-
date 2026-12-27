// Run in mongosh after selecting/creating the telecom database.
db.notificationLog.drop();
db.notificationLog.insertMany([
  { subscriberId: 1, message: "Low balance", isRead: false, createdAt: new Date() },
  { subscriberId: 1, message: "Recharge reminder", isRead: true, createdAt: new Date() },
  { subscriberId: 2, message: "Low balance", isRead: false, createdAt: new Date() },
  { subscriberId: 3, message: "Recharge reminder", isRead: false, createdAt: new Date() },
  { subscriberId: 3, message: "Recharge successful", isRead: true, createdAt: new Date() }
]);

db.unread_notification_count_view.drop();
db.createView(
  "unread_notification_count_view",
  "notificationLog",
  [
    { $match: { isRead: false } },
    { $group: {
        _id: "$subscriberId",
        unreadCount: { $sum: 1 }
    }},
    { $project: { _id: 0, subscriberId: "$_id", unreadCount: 1 } },
    { $sort: { subscriberId: 1 } }
  ]
);

db.unread_notification_count_view.find();
