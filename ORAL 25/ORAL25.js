// MongoDB Practical 25
// Database: BSIOTR

// WINDOWS 10 PRO COMMANDS
mongod
// (Open new CMD window)
mongosh

// 🐧 UBUNTU COMMANDS
sudo systemctl start mongodb
sudo systemctl status mongodb
mongo


// find() → to view data
// insertMany() / insertOne() → to insert data
// mapReduce() → performs map and reduce operations on documents
// emit() → used inside map function to emit key-value pairs
// Array.sum() → sums numeric values in reduce phase
// $group → groups documents (used in aggregation alternative)
// $unwind → separates array elements for grouping
// pretty() → displays results neatly


// DATABASE & COLLECTION SETUP

// 1. Switch to or create database
use BSIOTR;

// 2. Create collection 'users'
db.createCollection("users");

// 3. Insert user documents
db.users.insertMany([
    {
        id: 0,
        name: "Leanne Flinn",
        email: "leanne.flinn@unilogic.com",
        work: "Unilogic",
        age: 27,
        gender: "Male",
        Salary: 16660,
        hobbies: ["Acrobatics", "Photography", "Papier-Mache"]
    },
    {
        id: 1,
        name: "Emma Watson",
        email: "emma.watson@abc.com",
        work: "TechNova",
        age: 25,
        gender: "Female",
        Salary: 20500,
        hobbies: ["Photography", "Reading", "Traveling"]
    },
    {
        id: 2,
        name: "John Doe",
        email: "john.doe@xyz.com",
        work: "Innotech",
        age: 29,
        gender: "Male",
        Salary: 19000,
        hobbies: ["Gaming", "Traveling", "Photography"]
    },
    {
        id: 3,
        name: "Sophia Smith",
        email: "sophia.smith@pqr.com",
        work: "SoftCom",
        age: 24,
        gender: "Female",
        Salary: 18000,
        hobbies: ["Cooking", "Acrobatics", "Traveling"]
    }
]);


// QUERIES

// 1. Get the count of Males and Females
// mapReduce() groups by gender
// emit(key,value) → sends gender as key, 1 as value
// Array.sum(values) → adds total per gender
var mapGender = function() {
    emit(this.gender, 1);
};

var reduceGender = function(key, values) {
    return Array.sum(values);
};

// Execute MapReduce and store results in 'gender_count' collection
db.users.mapReduce(
    mapGender,
    reduceGender,
    { out: "gender_count" }
);

// Display formatted result
db.gender_count.find().pretty();


// 2. Count the number of users in each hobby
// Each user may have multiple hobbies (array)
// emit() emits one record per hobby
// Array.sum(values) totals users per hobby
// Map function → emits each hobby with a count of 1
var mapHobby = function() {
  if (this.hobbies)
    this.hobbies.forEach(h => emit(h, 1));
};

// Reduce function → sums up all counts for each hobby
var reduceHobby = function(key, values) {
  return Array.sum(values);
};

// Run MapReduce
db.users.mapReduce(mapHobby, reduceHobby, { out: "hobby_count" });

// View results
db.hobby_count.find();


// see PDF of Ans key for if you didnt receive it but this one as faster and simpler 
var mapHobby = function() {
    if (this.hobbies) {
        this.hobbies.forEach(function(hobby) {
            emit(hobby, 1);
        });
    }
};

var reduceHobby = function(key, values) {
    return Array.sum(values);
};

// Execute MapReduce and store results in 'hobby_count' collection
db.users.mapReduce(
    mapHobby,
    reduceHobby,
    { out: "hobby_count" }
);

// Display formatted result
db.hobby_count.find().pretty();


// AGGREGATION ALTERNATIVES (For Viva Reference)

// Count of Males and Females
db.users.aggregate([
    { $group: { _id: "$gender", Total: { $sum: 1 } } }
]);

// Count of users in each hobby
db.users.aggregate([
    { $unwind: "$hobbies" },
    { $group: { _id: "$hobbies", TotalUsers: { $sum: 1 } } }
]);
