// MongoDB Practical 19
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

// Script to create Database and perform operations

// Switch to or create database
use BSIOTR;

// Create Collections and Insert Initial Data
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

// Queries
// You can write the print commands if you want they are optional
// Avoid them as they are time consuming during execution

// 1 Find the information about all teachers

print("\n1. All Teachers:");
db.Teachers.find().pretty();

// 2 Find all teachers of Computer department

print("\n2. Teachers from Computer Department:");
db.Teachers.find({ dname: "COMP" }).pretty();

// 3 Find all teachers of Computer, IT, and E&TC departments

print("\n3. Teachers from COMP, IT, E&TC Departments:");
db.Teachers.find({ dname: { $in: ["COMP", "IT", "E&TC"] } }).pretty();

// 4 Find teachers of COMP, IT, E&TC with salary >= 10000

print("\n4. Teachers from COMP, IT, E&TC with Salary >= 10000:");
db.Teachers.find({
    dname: { $in: ["COMP", "IT", "E&TC"] },
    salary: { $gte: 10000 }
}).pretty();

// 5 Find student info having roll_no = 2 or Sname = "xyz"

print("\n5. Student info (roll_no=2 or Sname=xyz):");
db.Students.find({
    $or: [{ roll_no: 2 }, { Sname: "XYZ" }]
}).pretty();

// 6 Update experience of teacher 'Praveen' to 10 years (insert if not exists)

print("\n6. Update Praveen's experience to 10 years:");
db.Teachers.updateOne(
    { Tname: "Praveen" },
    { $set: { experience: 10 } },
    { upsert: true }
);

// 7 Update department of all IT teachers to COMP

print("\n7. Update all IT teachers to COMP department:");
db.Teachers.updateMany(
    { dname: "IT" },
    { $set: { dname: "COMP" } }
);

// 8 Display teacher name and experience only

print("\n8. Teacher name and experience:");
db.Teachers.find({}, { _id: 0, Tname: 1, experience: 1 }).pretty();

// 9 Using save() method to insert one entry in Department collection

print("\n9. Insert one entry in Department collection using save():");
db.Department.save({ dno: 10, dname: "Mechanical", hod: "Suresh" });

// 10  Using save() method to change dept of teacher Rajesh to IT

print("\n10. Change dept of teacher Rajesh to IT using save():");

// (a) Using save() method 

var raj = db.Teachers.findOne({ Tname: "Rajesh" });
if (raj) {
    raj.dname = "IT";
    db.Teachers.save(raj);
    print("Department updated using save() method");
} else {
    print("Teacher Rajesh not found using save()");
}

// (b) Using updateOne() method 

db.Teachers.updateOne(
    { Tname: "Rajesh" },
    { $set: { dname: "IT" } }
);
print("✔ Department updated using updateOne() method");

// 11 Delete all documents from Teachers having IT dept

print("\n11. Delete teachers from IT department:");
db.Teachers.deleteMany({ dname: "IT" });

// 12 Display first 3 documents from Teachers collection (ascending order)

print("\n12. First 3 Teachers (ascending order by name):");
db.Teachers.find().sort({ Tname: 1 }).limit(3).pretty();

print("\n==== Practical 19 Completed Successfully ====\n");
