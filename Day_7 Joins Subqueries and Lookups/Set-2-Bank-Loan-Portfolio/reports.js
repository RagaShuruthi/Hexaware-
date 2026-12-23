use("BankLoanMongoDB");
["customers","branches","loans","repayments","guarantors","loanGuarantors"].forEach(c=>db.getCollection(c).drop());
db.customers.insertMany([{_id:201,customerName:"Rajesh Sharma",city:"Mumbai"},{_id:202,customerName:"Anita Desai",city:"Pune"},{_id:203,customerName:"Vikram Patel",city:"Ahmedabad"},{_id:204,customerName:"Kavita Rao",city:"Bengaluru"},{_id:205,customerName:"Suresh Nair",city:"Chennai"},{_id:206,customerName:"Pooja Mehta",city:"Mumbai"},{_id:207,customerName:"Manoj Verma",city:"Delhi"}]);
db.branches.insertMany([{_id:1,branchName:"Mumbai Main Branch",city:"Mumbai"},{_id:2,branchName:"Pune Central Branch",city:"Pune"},{_id:3,branchName:"Bengaluru Tech Branch",city:"Bengaluru"},{_id:4,branchName:"Chennai South Branch",city:"Chennai"},{_id:5,branchName:"Jaipur City Branch",city:"Jaipur"}]);
db.loans.insertMany([
{_id:5001,customerId:201,branchId:1,loanType:"Home Loan",loanAmount:2500000,status:"Active"},
{_id:5002,customerId:201,branchId:2,loanType:"Auto Loan",loanAmount:800000,status:"Active"},
{_id:5003,customerId:202,branchId:1,loanType:"Business Loan",loanAmount:1500000,status:"Overdue"},
{_id:5004,customerId:202,branchId:3,loanType:"Personal Loan",loanAmount:300000,status:"Active"},
{_id:5005,customerId:203,branchId:1,loanType:"Personal Loan",loanAmount:400000,status:"Overdue"},
{_id:5006,customerId:204,branchId:2,loanType:"Home Loan",loanAmount:3200000,status:"Active"},
{_id:5007,customerId:205,branchId:3,loanType:"Education Loan",loanAmount:600000,status:"Pending"},
{_id:5008,customerId:206,branchId:2,loanType:"Business Loan",loanAmount:1200000,status:"Overdue"},
{_id:5009,customerId:207,branchId:1,loanType:"Auto Loan",loanAmount:900000,status:"Closed"}]);
db.repayments.insertMany([{_id:1,loanId:5001,paymentDate:ISODate("2026-10-01"),amountPaid:25000,mode:"ECS"},{_id:2,loanId:5001,paymentDate:ISODate("2026-11-01"),amountPaid:25000,mode:"UPI"},{_id:3,loanId:5002,paymentDate:ISODate("2026-11-05"),amountPaid:18000,mode:"NEFT"},{_id:4,loanId:5003,paymentDate:ISODate("2026-10-01"),amountPaid:30000,mode:"ECS"},{_id:5,loanId:5006,paymentDate:ISODate("2026-11-12"),amountPaid:32000,mode:"ECS"}]);
db.guarantors.insertMany([{_id:301,guarantorName:"Vikram Patel",customerId:203},{_id:302,guarantorName:"Kavita Rao",customerId:204},{_id:303,guarantorName:"Ramesh Iyer",customerId:null},{_id:304,guarantorName:"Sunita Joshi",customerId:null},{_id:305,guarantorName:"Rajesh Sharma",customerId:201}]);
db.loanGuarantors.insertMany([{_id:1,loanId:5001,guarantorId:301,relationship:"Business Partner"},{_id:2,loanId:5003,guarantorId:302,relationship:"Colleague"},{_id:3,loanId:5005,guarantorId:303,relationship:"Father"},{_id:4,loanId:5006,guarantorId:305,relationship:"Friend"},{_id:5,loanId:5007,guarantorId:304,relationship:"Aunt"}]);
print("Pipeline 1: Loans with customer and branch");
printjson(db.loans.aggregate([{$lookup:{from:"customers",localField:"customerId",foreignField:"_id",as:"customer"}},{$unwind:"$customer"},{$lookup:{from:"branches",localField:"branchId",foreignField:"_id",as:"branch"}},{$unwind:"$branch"},{$project:{loanType:1,loanAmount:1,status:1,customerName:"$customer.customerName",branchName:"$branch.branchName"}}]).toArray());
print("Pipeline 2: Loan repayment totals");
printjson(db.loans.aggregate([{$lookup:{from:"repayments",localField:"_id",foreignField:"loanId",as:"repayments"}},{$project:{loanType:1,loanAmount:1,repaymentCount:{$size:"$repayments"},totalRepaid:{$sum:"$repayments.amountPaid"},repayments:1}}]).toArray());
print("Pipeline 3: Loans with guarantors");
printjson(db.loanGuarantors.aggregate([{$lookup:{from:"loans",localField:"loanId",foreignField:"_id",as:"loan"}},{$unwind:"$loan"},{$lookup:{from:"guarantors",localField:"guarantorId",foreignField:"_id",as:"guarantor"}},{$unwind:"$guarantor"},{$project:{loanId:1,relationship:1,loanType:"$loan.loanType",guarantorName:"$guarantor.guarantorName"}}]).toArray());
