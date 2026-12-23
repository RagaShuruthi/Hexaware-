use("LogisticsMongoDB");
["customers","hubs","carriers","employees","shipments","deliveryEvents"].forEach(c=>db.getCollection(c).drop());
db.customers.insertMany([
{_id:101,customerName:"Asha Logistics Pvt Ltd",city:"Chennai"},{_id:102,customerName:"Bharat Retail Co",city:"Mumbai"},
{_id:103,customerName:"Crest Electronics",city:"Bengaluru"},{_id:104,customerName:"Delta Pharma",city:"Hyderabad"},
{_id:105,customerName:"Evergreen Foods",city:"Delhi"},{_id:106,customerName:"Zenith Textiles",city:"Kolkata"}]);
db.hubs.insertMany([{_id:1,hubName:"Chennai Central Hub",city:"Chennai",region:"South"},{_id:2,hubName:"Mumbai West Hub",city:"Mumbai",region:"West"},{_id:3,hubName:"Bengaluru Tech Hub",city:"Bengaluru",region:"South"},{_id:4,hubName:"Delhi North Hub",city:"Delhi",region:"North"},{_id:5,hubName:"Hyderabad South Hub",city:"Hyderabad",region:"South"}]);
db.carriers.insertMany([{_id:1,carrierName:"SwiftExpress",serviceType:"Express"},{_id:2,carrierName:"BlueCargo",serviceType:"Standard"},{_id:3,carrierName:"FastTrack Freight",serviceType:"Priority"},{_id:4,carrierName:"MetroHaul",serviceType:"Economy"}]);
db.shipments.insertMany([
{_id:1001,customerId:101,carrierId:1,sourceHubId:1,destHubId:1,shippingCost:1200,delayDays:0,status:"Delivered"},
{_id:1002,customerId:101,carrierId:1,sourceHubId:1,destHubId:2,shippingCost:2500,delayDays:1,status:"Delivered"},
{_id:1003,customerId:101,carrierId:2,sourceHubId:2,destHubId:3,shippingCost:2200,delayDays:3,status:"Delayed"},
{_id:1004,customerId:101,carrierId:4,sourceHubId:2,destHubId:4,shippingCost:3100,delayDays:5,status:"Delayed"},
{_id:1005,customerId:102,carrierId:2,sourceHubId:3,destHubId:5,shippingCost:2100,delayDays:4,status:"Delayed"},
{_id:1006,customerId:102,carrierId:1,sourceHubId:1,destHubId:1,shippingCost:1800,delayDays:1,status:"Delivered"},
{_id:1007,customerId:103,carrierId:3,sourceHubId:2,destHubId:2,shippingCost:1900,delayDays:2,status:"Delivered"},
{_id:1008,customerId:103,carrierId:3,sourceHubId:3,destHubId:3,shippingCost:1600,delayDays:0,status:"Delivered"},
{_id:1009,customerId:104,carrierId:4,sourceHubId:1,destHubId:4,shippingCost:2700,delayDays:4,status:"Delayed"},
{_id:1010,customerId:104,carrierId:2,sourceHubId:2,destHubId:5,shippingCost:1400,delayDays:3,status:"Delayed"},
{_id:1011,customerId:105,carrierId:1,sourceHubId:3,destHubId:1,shippingCost:950,delayDays:0,status:"Pending"},
{_id:1012,customerId:106,carrierId:3,sourceHubId:1,destHubId:2,shippingCost:1500,delayDays:1,status:"Pending"}]);
db.deliveryEvents.insertMany([
{_id:1,shipmentId:1001,hubId:1,eventType:"Picked Up",eventTime:ISODate("2026-11-01T09:00:00Z")},
{_id:2,shipmentId:1001,hubId:1,eventType:"Delivered",eventTime:ISODate("2026-11-02T14:30:00Z")},
{_id:3,shipmentId:1002,hubId:1,eventType:"Dispatched",eventTime:ISODate("2026-11-02T10:00:00Z")},
{_id:4,shipmentId:1002,hubId:2,eventType:"Delivered",eventTime:ISODate("2026-11-05T16:00:00Z")},
{_id:5,shipmentId:1003,hubId:2,eventType:"Dispatched",eventTime:ISODate("2026-11-03T11:00:00Z")},
{_id:6,shipmentId:1003,hubId:3,eventType:"Held at Hub",eventTime:ISODate("2026-11-07T18:00:00Z")},
{_id:7,shipmentId:1004,hubId:4,eventType:"Delivered",eventTime:ISODate("2026-11-13T17:45:00Z")},
{_id:8,shipmentId:1006,hubId:1,eventType:"Delivered",eventTime:ISODate("2026-11-08T13:00:00Z")}]);
print("Pipeline 1: Shipments and events");
printjson(db.shipments.aggregate([{$lookup:{from:"deliveryEvents",localField:"_id",foreignField:"shipmentId",as:"events"}},{$project:{status:1,delayDays:1,eventCount:{$size:"$events"},events:1}},{$sort:{_id:1}}]).toArray());
print("Pipeline 2: Customers and shipments");
printjson(db.customers.aggregate([{$lookup:{from:"shipments",localField:"_id",foreignField:"customerId",as:"shipments"}},{$project:{customerName:1,city:1,totalShipments:{$size:"$shipments"},totalShippingCost:{$sum:"$shipments.shippingCost"}}}]).toArray());
print("Pipeline 3: Carrier delay statistics");
printjson(db.carriers.aggregate([{$lookup:{from:"shipments",localField:"_id",foreignField:"carrierId",as:"shipments"}},{$unwind:"$shipments"},{$group:{_id:"$_id",carrierName:{$first:"$carrierName"},shipmentCount:{$sum:1},averageDelay:{$avg:"$shipments.delayDays"}}},{$sort:{averageDelay:-1}}]).toArray());
