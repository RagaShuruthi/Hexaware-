// Day 6 - Set 3: MongoDB aggregation on usage_events
db = db.getSiblingDB("telecom_practice_db");
db.usage_events.drop();
db.usage_events.insertMany([
 {subscriber_id:101,tower:"CHN-T01",session_seconds:150,data_mb:140,event_time:new Date("2026-09-08T09:10:00Z")},
 {subscriber_id:102,tower:"CHN-T01",session_seconds:270,data_mb:220,event_time:new Date("2026-09-08T09:45:00Z")},
 {subscriber_id:103,tower:"BLR-T02",session_seconds:480,data_mb:650,event_time:new Date("2026-09-08T10:05:00Z")},
 {subscriber_id:104,tower:"CHN-T01",session_seconds:210,data_mb:300,event_time:new Date("2026-09-08T10:35:00Z")},
 {subscriber_id:101,tower:"CHN-T01",session_seconds:330,data_mb:180,event_time:new Date("2026-09-08T10:50:00Z")}
]);

// Pipeline 1: Total data usage and event count for each hour
print("Pipeline 1 - Hourly usage");
printjson(db.usage_events.aggregate([
 {$match:{event_time:{$gte:new Date("2026-09-08T00:00:00Z"),$lt:new Date("2026-09-09T00:00:00Z")}}},
 {$group:{_id:{$dateToString:{format:"%Y-%m-%d %H:00",date:"$event_time"}},
          total_data_mb:{$sum:"$data_mb"},event_count:{$sum:1}}},
 {$sort:{_id:1}}
]).toArray());

// Pipeline 2: Average session length in seconds
print("Pipeline 2 - Average session length");
printjson(db.usage_events.aggregate([
 {$match:{event_time:{$gte:new Date("2026-09-08T00:00:00Z"),$lt:new Date("2026-09-09T00:00:00Z")}}},
 {$group:{_id:null,average_session_seconds:{$avg:"$session_seconds"}}}
]).toArray());

// Pipeline 3: Cell tower with the highest number of usage events
print("Pipeline 3 - Busiest cell tower");
printjson(db.usage_events.aggregate([
 {$match:{event_time:{$gte:new Date("2026-09-08T00:00:00Z"),$lt:new Date("2026-09-09T00:00:00Z")}}},
 {$group:{_id:"$tower",event_count:{$sum:1},total_data_mb:{$sum:"$data_mb"}}},
 {$sort:{event_count:-1,total_data_mb:-1}},
 {$limit:1}
]).toArray());
