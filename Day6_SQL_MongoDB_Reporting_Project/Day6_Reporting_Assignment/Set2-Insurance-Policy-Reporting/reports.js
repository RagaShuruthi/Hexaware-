// Day 6 - Set 2: MongoDB aggregation on claim_notes
db = db.getSiblingDB("insurance_practice_db");
db.claim_notes.drop();
db.claim_notes.insertMany([
 {claim_id:701,status:"Approved",damage_type:"Vehicle Glass",reported_at:new Date("2026-06-10T08:00:00Z"),closed_at:new Date("2026-06-14T08:00:00Z")},
 {claim_id:702,status:"Approved",damage_type:"Hospital",reported_at:new Date("2026-09-12T09:00:00Z"),closed_at:new Date("2026-09-18T09:00:00Z")},
 {claim_id:703,status:"Review",damage_type:"Hospital",reported_at:new Date("2026-09-20T10:00:00Z"),closed_at:null},
 {claim_id:704,status:"Approved",damage_type:"Body Work",reported_at:new Date("2026-09-22T10:00:00Z"),closed_at:new Date("2026-09-25T10:00:00Z")},
 {claim_id:705,status:"Rejected",damage_type:"Water Leak",reported_at:new Date("2026-09-25T10:00:00Z"),closed_at:null}
]);

// Pipeline 1: Number of claims in each status
print("Pipeline 1 - Claims by status");
printjson(db.claim_notes.aggregate([
 {$match:{status:{$in:["Approved","Review","Rejected"]}}},
 {$group:{_id:"$status",claim_count:{$sum:1}}},
 {$sort:{claim_count:-1,_id:1}}
]).toArray());

// Pipeline 2: Average settlement time for closed claims
print("Pipeline 2 - Average settlement time");
printjson(db.claim_notes.aggregate([
 {$match:{closed_at:{$ne:null}}},
 {$project:{days_to_close:{$divide:[{$subtract:["$closed_at","$reported_at"]},86400000]}}},
 {$group:{_id:null,average_days:{$avg:"$days_to_close"}}}
]).toArray());

// Pipeline 3: Three most common damage types
print("Pipeline 3 - Top damage types");
printjson(db.claim_notes.aggregate([
 {$match:{damage_type:{$ne:null}}},
 {$group:{_id:"$damage_type",claim_count:{$sum:1}}},
 {$sort:{claim_count:-1,_id:1}},
 {$limit:3}
]).toArray());
