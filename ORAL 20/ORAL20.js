// MongoDB Practical 20
// Database: BSIOTR

//  WINDOWS 10 PRO COMMANDS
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
// pretty() → for clean output display
// sort() + limit() → to control output order and count

// 1 Switch to or create database
use BSIOTR;

// 2 Create Collections and Insert Initial Data
db.createCollection("Teachers");
// Teachers Collection
db.Teachers.insertMany([
    { Tname: "Praveen", dno: 1, dname: "COMP", experience: 5, salary: 30000, date_of_joining: "2018-06-15" },
    { Tname: "Rajesh", dno: 2, dname: "IT", experience: 7, salary: 24000, date_of_joining: "2017-07-10" },
    { Tname: "Sneha", dno: 3, dname: "E&TC", experience: 8, salary: 28000, date_of_joining: "2016-03-12" },
    { Tname: "Amit", dno: 4, dname: "COMP", experience: 4, salary: 27000, date_of_joining: "2020-01-10" },
    { Tname: "Pooja", dno: 5, dname: "IT", experience: 6, salary: 26000, date_of_joining: "2019-09-25" }
]);

// Students Collection
db.Students.insertMany([
    { Sname: "Ravi", roll_no: 21, class: "SE" },
    { Sname: "XYZ", roll_no: 25, class: "TE" },
    { Sname: "Meena", roll_no: 23, class: "BE" }
]);

// 3 Find the information about two teachers
db.Teachers.find().limit(2).pretty();

// 4 Find all teachers of Computer department
db.Teachers.find({ dname: "COMP" }).pretty();

// 5 Find all teachers of Computer, IT, and E&TC departments
db.Teachers.find({ dname: { $in: ["COMP", "IT", "E&TC"] } }).pretty();

// 6 Find teachers of COMP, IT, E&TC with salary >= 25000
db.Teachers.find({
    dname: { $in: ["COMP", "IT", "E&TC"] },
    salary: { $gte: 25000 }
}).pretty();

// 7 Find student info having roll_no = 25 or Sname = "xyz"
db.Students.find({
    $or: [{ roll_no: 25 }, { Sname: "XYZ" }]
}).pretty();

// 8 Update experience of teacher 'Praveen' to 10 years (insert if not exists)
db.Teachers.updateOne(
    { Tname: "Praveen" },
    { $set: { experience: 10 } },
    { upsert: true }
);

// 9 Update department of all IT teachers to COMP
db.Teachers.updateMany(
    { dname: "IT" },
    { $set: { dname: "COMP" } }
);

// 10 Display teacher name and experience only
db.Teachers.find({}, { _id: 0, Tname: 1, experience: 1 }).pretty();

// 11 Using save() method to insert one entry in Department collection
db.Department.save({ dno: 12, dname: "Civil", hod: "Suresh" });

// 12 (Alternative) Using updateOne() for reference
db.Department.updateOne(
    { dno: 12 },
    { $set: { hod: "Suresh Patil" } },
    { upsert: true }
);

// 13 Delete all documents from Teachers having IT dept
db.Teachers.deleteMany({ dname: "IT" });

// 14 Display first 5 documents from Teachers collection (ascending order)
db.Teachers.find().sort({ Tname: 1 }).limit(5).pretty();
