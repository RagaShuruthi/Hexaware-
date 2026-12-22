// Day 6 - Set 1: MongoDB aggregation on retail orders
db = db.getSiblingDB("retail_sales_practice_db");
db.orders.drop();
db.orders.insertMany([
 {order_id:3001,city:"Chennai",order_date:new Date("2026-08-06"),items:[
  {product:"Bluetooth Speaker",revenue:3500},{product:"Steel Bottle",revenue:500}]},
 {order_id:3002,city:"Chennai",order_date:new Date("2026-08-19"),items:[
  {product:"Travel Backpack",revenue:2050}]},
 {order_id:3003,city:"Chennai",order_date:new Date("2026-09-04"),items:[
  {product:"Study Table Lamp",revenue:1900}]},
 {order_id:3004,city:"Chennai",order_date:new Date("2026-09-21"),items:[
  {product:"Wireless Keyboard",revenue:4100}]},
 {order_id:3005,city:"Pune",order_date:new Date("2026-09-21"),items:[
  {product:"Travel Backpack",revenue:4400}]},
 {order_id:3006,city:"Kochi",order_date:new Date("2026-09-27"),items:[
  {product:"Sketch Book Set",revenue:1500}]}
]);

// Pipeline 1: Month-wise sales
print("Pipeline 1 - Month-wise sales");
printjson(db.orders.aggregate([
 {$match:{order_date:{$gte:new Date("2026-08-01"),$lt:new Date("2026-10-01")}}},
 {$unwind:"$items"},
 {$group:{_id:{$dateToString:{format:"%Y-%m",date:"$order_date"}},
          sales:{$sum:"$items.revenue"},orders:{$addToSet:"$order_id"}}},
 {$project:{sales:1,order_count:{$size:"$orders"}}},
 {$sort:{_id:1}}
]).toArray());

// Pipeline 2: Top five products by revenue
print("Pipeline 2 - Top products");
printjson(db.orders.aggregate([
 {$match:{order_date:{$gte:new Date("2026-08-01"),$lt:new Date("2026-10-01")}}},
 {$unwind:"$items"},
 {$group:{_id:"$items.product",total_revenue:{$sum:"$items.revenue"}}},
 {$sort:{total_revenue:-1}},
 {$limit:5}
]).toArray());

// Pipeline 3: Average basket value per city
print("Pipeline 3 - Average basket by city");
printjson(db.orders.aggregate([
 {$match:{order_date:{$gte:new Date("2026-08-01"),$lt:new Date("2026-10-01")}}},
 {$unwind:"$items"},
 {$group:{_id:{order:"$order_id",city:"$city"},basket_total:{$sum:"$items.revenue"}}},
 {$group:{_id:"$_id.city",average_basket:{$avg:"$basket_total"}}},
 {$sort:{average_basket:-1}}
]).toArray());
