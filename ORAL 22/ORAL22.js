// MongoDB Practical 22
// Database: BSIOTR

// WINDOWS 10 PRO COMMANDS
// ---------------------------
mongod
// (Open new CMD window)
mongosh

// UBUNTU COMMANDS
// ---------------------------
sudo systemctl start mongodb
sudo systemctl status mongodb
mongo

// find() → to view data
// insertMany() / save() → to insert data
// updateOne() / updateMany() → to modify data
// deleteMany() → to remove data
// aggregate() → to perform calculations like avg, min, max, sum
// createIndex() → to create indexes (unique or compound)
// getIndexes() → to show all indexes of a collection
// pretty() → for clean output display
// $match → filters specific documents (like WHERE)
// $group → groups documents for calculations
// $avg / $min / $max / $sum → used inside $group for math operations

// $eq  → Equal to  
// Example: {salary: {$eq: 10000}}  
// Explanation: Finds documents where salary = 10000

// $ne  → Not equal to  
// Example: {salary: {$ne: 10000}}  
// Explanation: Finds documents where salary ≠ 10000

// $gt  → Greater than  
// Example: {salary: {$gt: 10000}}  
// Explanation: Finds documents where salary > 10000

// $gte → Greater than or equal to  
// Example: {salary: {$gte: 10000}}  
// Explanation: Finds documents where salary ≥ 10000

// $lt  → Less than  
// Example: {salary: {$lt: 10000}}  
// Explanation: Finds documents where salary < 10000

// $lte → Less than or equal to  
// Example: {salary: {$lte: 10000}}  
// Explanation: Finds documents where salary ≤ 10000

// $in  → Matches any value in an array  
// Example: {dname: {$in: ["COMP", "IT"]}}  
// Explanation: Finds documents where dept is COMP or IT

// $and, $or, $not → Logical operators  
// Explanation: Used to combine multiple conditions


// DATABASE & COLLECTION SETUP

// 1. Switch to or create database
use BSIOTR;

// 2. Create Collections and Insert Initial Data
db.createCollection("Teachers");

// Teachers Collection
db.Teachers.insertMany([
    { Tname: "Praveen", dno: 1, dname: "COMP", experience: 5, salary: 30000, date_of_joining: "2018-06-15" },
    { Tname: "Rajesh", dno: 2, dname: "IT", experience: 7, salary: 25000, date_of_joining: "2017-07-10" },
    { Tname: "Sneha", dno: 3, dname: "E&TC", experience: 8, salary: 28000, date_of_joining: "2016-03-12" },
    { Tname: "Amit", dno: 4, dname: "COMP", experience: 4, salary: 27000, date_of_joining: "2020-01-10" },
    { Tname: "Pooja", dno: 5, dname: "IT", experience: 6, salary: 26000, date_of_joining: "2019-09-25" },
    { Tname: "Ravi", dno: 6, dname: "COMP", experience: 3, salary: 20000, date_of_joining: "2021-11-11" }
]);

// Students Collection
db.Students.insertMany([
    { Sname: "Ravi", roll_no: 1, class: "SE" },
    { Sname: "XYZ", roll_no: 2, class: "TE" },
    { Sname: "Meena", roll_no: 3, class: "BE" }
]);

// QUERIES

// 1. Display department-wise average salary
// $group groups data by department and $avg calculates the average
db.Teachers.aggregate([
    { $group: { _id: "$dname", AvgSalary: { $avg: "$salary" } } }
]);

// 2. Display number of employees working in each department
// $sum:1 counts the number of documents in each group
db.Teachers.aggregate([                         
    { $group: { _id: "$dname", TotalEmployees: { $sum: 1 } } }
]);

// 3. Display department-wise total salary where total salary >= 50000
// $sum adds salary, and $match filters total >= 50000
db.Teachers.aggregate([
    { $group: { _id: "$dname", TotalSalary: { $sum: "$salary" } } },
    { $match: { TotalSalary: { $gte: 50000 } } }
]);

// Alternative using $count
db.Teachers.aggregate([
    { $group: { _id: "$dname" } },
    { $count: "TotalDepartments" }   // Counts total number of unique departments
]);


// 4. Display maximum and minimum salary using aggregation
// $max and $min find highest and lowest salaries in each department

// Find teacher with maximum salary
db.Teachers.find().sort({ salary: -1 }).limit(1);

// Find teacher with minimum salary
db.Teachers.find().sort({ salary: 1 }).limit(1);

// Actual Query
db.Teachers.aggregate([
    {
        $group: {
            _id: "$dname",
            MaxSalary: { $max: "$salary" },
            MinSalary: { $min: "$salary" }
        }
    }
]);

// 5. Create a unique index on any field (e.g., roll_no in Students)
db.Students.createIndex({ roll_no: 1 }, { unique: true });

// 6. Create a compound index on multiple fields (e.g., dname and salary in Teachers)
db.Teachers.createIndex({ dname: 1, salary: -1 });

// 7. Show all indexes created in database DYPIT
// First switch to DYPIT and use getIndexes() on any collection
use DYPIT;
db.getCollectionNames().forEach(function(coll) {
    print("Indexes for collection:", coll);
    printjson(db.getCollection(coll).getIndexes());
});

// 8. Show all indexes created in above collections (in BSIOTR)
use BSIOTR;
print("Indexes in Teachers collection:");
printjson(db.Teachers.getIndexes());

print("Indexes in Students collection:");
printjson(db.Students.getIndexes());
