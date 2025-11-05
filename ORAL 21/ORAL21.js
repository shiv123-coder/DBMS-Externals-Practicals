// MongoDB Practical 21
// Database: BSIOTR

// WINDOWS 10 PRO COMMANDS
// ---------------------------
mongod
// (Open new CMD window)
mongosh

//  UBUNTU COMMANDS
// ---------------------------
sudo systemctl start mongodb
sudo systemctl status mongodb
mongo

// find() → to view data
// insertMany() / save() → to insert data
// updateOne() / updateMany() → to modify data
// deleteMany() → to remove data
// aggregate() → to perform calculations like avg, min, max, sum
// pretty() → for clean output display
// sort() + limit() → to control output order and count
// $match → used inside aggregate() to filter specific documents (like WHERE condition)
// $group → used inside aggregate() to group documents and perform calculations
// $avg / $min / $max / $sum → used inside $group to calculate average, min, max, sum

//  DATABASE & COLLECTION SETUP

// 1. Switch to or create database
use BSIOTR;

// 2. Create Collections and Insert Initial Data
db.createCollection("Teachers");
// Teachers Collection
db.Teachers.insertMany([
    { Tname: "Praveen", dno: 1, dname: "COMP", experience: 5, salary: 12000, date_of_joining: "2018-06-15" },
    { Tname: "Rajesh", dno: 2, dname: "IT", experience: 7, salary: 9000, date_of_joining: "2017-07-10" },
    { Tname: "Sneha", dno: 3, dname: "E&TC", experience: 8, salary: 15000, date_of_joining: "2016-03-12" },
    { Tname: "Amit", dno: 4, dname: "COMP", experience: 4, salary: 9500, date_of_joining: "2020-01-10" },
    { Tname: "Pooja", dno: 5, dname: "IT", experience: 6, salary: 10500, date_of_joining: "2019-09-25" }
]);

// Students Collection
db.Students.insertMany([
    { Sname: "Ravi", roll_no: 1, class: "SE" },
    { Sname: "XYZ", roll_no: 2, class: "TE" },
    { Sname: "Meena", roll_no: 3, class: "BE" }
]);

//  QUERIES

// 1. Find the information about all teachers
db.Teachers.find().pretty();

// 2. Find the average salary of teachers in Computer department
// $match filters documents (like WHERE), $group groups and calculates avg
db.Teachers.aggregate([
    { $match: { dname: "COMP" } },
    { $group: { _id: "COMP", AvgSalary: { $avg: "$salary" } } }
]);

// 3. Find the minimum and maximum salary of E&TC department teachers
// $min and $max calculate minimum and maximum values in a group
db.Teachers.aggregate([
    { $match: { dname: "E&TC" } },
    {
        $group: {
            _id: "E&TC",
            MinSalary: { $min: "$salary" },
            MaxSalary: { $max: "$salary" }
        }
    }
]);

// 4. Find all teachers of Computer, IT, and E&TC departments having salary >= 10000
db.Teachers.find({
    dname: { $in: ["COMP", "IT", "E&TC"] },
    salary: { $gte: 10000 }
}).pretty();

// 5. Find student info having roll_no = 2 or Sname = "xyz"
db.Students.find({
    $or: [{ roll_no: 2 }, { Sname: "XYZ" }]
}).pretty();

// 6. Update experience of teacher 'Praveen' to 10 years (insert if not exists)
db.Teachers.updateOne(
    { Tname: "Praveen" },
    { $set: { experience: 10 } },
    { upsert: true }
);

// 7. Update department of all IT teachers to COMP
db.Teachers.updateMany(
    { dname: "IT" },
    { $set: { dname: "COMP" } }
);

// 8. Find teacher name and experience only
db.Teachers.find({}, { _id: 0, Tname: 1, experience: 1 }).pretty();

// 9. Using save() method to insert one entry in Department collection
db.Department.save({ dno: 6, dname: "Civil", hod: "Suresh" });

// 10. Find total salary of all teachers
// $sum adds up all salary values into one total
db.Teachers.aggregate([
    { $group: { _id: "Total", TotalSalary: { $sum: "$salary" } } }
]);
