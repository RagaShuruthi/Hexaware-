use("BankActivityDB");

db.activityLogs.drop();

db.createCollection("activityLogs", {
    capped: true,
    size: 100000,
    max: 1000
});

db.activityLogs.insertMany([
    { customerId: "C001", eventType: "login", eventTime: ISODate("2026-12-01T08:00:00Z"), details: "Mobile login" },
    { customerId: "C001", eventType: "transfer", eventTime: ISODate("2026-12-01T08:15:00Z"), details: "Money transfer" },
    { customerId: "C001", eventType: "login", eventTime: ISODate("2026-12-02T08:10:00Z"), details: "Web login" },
    { customerId: "C002", eventType: "login", eventTime: ISODate("2026-12-02T09:00:00Z"), details: "Mobile login" },
    { customerId: "C001", eventType: "logout", eventTime: ISODate("2026-12-02T09:30:00Z"), details: "User logout" },
    { customerId: "C001", eventType: "login", eventTime: ISODate("2026-12-03T07:50:00Z"), details: "Mobile login" },
    { customerId: "C003", eventType: "login", eventTime: ISODate("2026-12-03T10:00:00Z"), details: "Web login" },
    { customerId: "C001", eventType: "login", eventTime: ISODate("2026-12-04T08:20:00Z"), details: "Mobile login" },
    { customerId: "C002", eventType: "transfer", eventTime: ISODate("2026-12-04T11:00:00Z"), details: "Money transfer" },
    { customerId: "C001", eventType: "login", eventTime: ISODate("2026-12-05T08:05:00Z"), details: "Web login" },
    { customerId: "C004", eventType: "login", eventTime: ISODate("2026-12-05T09:00:00Z"), details: "Mobile login" },
    { customerId: "C001", eventType: "balance_check", eventTime: ISODate("2026-12-06T08:30:00Z"), details: "Checked balance" },
    { customerId: "C005", eventType: "login", eventTime: ISODate("2026-12-06T10:00:00Z"), details: "Web login" },
    { customerId: "C002", eventType: "login", eventTime: ISODate("2026-12-07T09:15:00Z"), details: "Mobile login" },
    { customerId: "C003", eventType: "transfer", eventTime: ISODate("2026-12-07T12:00:00Z"), details: "Money transfer" },
    { customerId: "C001", eventType: "login", eventTime: ISODate("2026-12-08T08:10:00Z"), details: "Mobile login" },
    { customerId: "C004", eventType: "logout", eventTime: ISODate("2026-12-08T10:30:00Z"), details: "User logout" },
    { customerId: "C005", eventType: "login", eventTime: ISODate("2026-12-09T07:45:00Z"), details: "Web login" },
    { customerId: "C001", eventType: "login", eventTime: ISODate("2026-12-10T08:00:00Z"), details: "Mobile login" },
    { customerId: "C003", eventType: "login", eventTime: ISODate("2026-12-10T09:20:00Z"), details: "Mobile login" }
]);

// Display all activity documents
db.activityLogs.find();

// First five login events of customer C001
db.activityLogs.find(
    { customerId: "C001", eventType: "login" }
).sort({ eventTime: 1 }).limit(5);
