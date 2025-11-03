// MongoDB Practical 23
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


// BASIC COMMANDS REFERENCE
// ---------------------------
// find() → View documents
// insertMany() / insertOne() → Insert records
// createIndex() → Create index on field(s)
// getIndexes() → Show existing indexes
// dropIndexes() → Remove created indexes
// pretty() → Format the output neatly
// $gt → Greater than condition in queries
// $and → Combine multiple conditions
// sort() → Arrange query results


// DATABASE & COLLECTION SETUP
// ---------------------------

// 1. Switch to or create database
use BSIOTR;

// 2. Create Collection ‘zipdata’ (acts like zip.json)
db.createCollection("zipdata");

// 3. Insert sample documents (instead of importing zip.json)
db.zipdata.insertMany([
    { city: "TIMKEN", state: "KS", population: 1800, location: { lat: 38.47, lon: -99.29 }, nearby: ["RUSH", "LACROSSE"] },
    { city: "HAYS", state: "KS", population: 2100, location: { lat: 38.87, lon: -99.32 }, nearby: ["VICTORIA", "RUSSELL"] },
    { city: "DODGE CITY", state: "KS", population: 1300, location: { lat: 37.75, lon: -100.02 }, nearby: ["CIMARRON", "SPEARVILLE"] },
    { city: "PUNE", state: "MH", population: 2500, location: { lat: 18.52, lon: 73.85 }, nearby: ["MUMBAI", "NASHIK"] },
    { city: "MUMBAI", state: "MH", population: 5000, location: { lat: 19.07, lon: 72.87 }, nearby: ["THANE", "PUNE"] },
    { city: "NAGPUR", state: "MH", population: 2400, location: { lat: 21.14, lon: 79.08 }, nearby: ["WARDHA", "AMRAVATI"] }
]);


// INDEX CREATION
// ---------------------------

// 1. Create Single Field Index on 'population'
db.zipdata.createIndex({ population: 1 });

// 2. Create Composite Index on 'state' and 'city'
db.zipdata.createIndex({ state: 1, city: 1 });

// 3. Create Multikey Index on 'nearby' (array field)
db.zipdata.createIndex({ nearby: 1 });

// 4. View all created indexes
db.zipdata.getIndexes();


// QUERIES
// ---------------------------

// 1. Display all cities having population above 1600
// $gt → greater than operator filters cities with population > 1600
db.zipdata.find({ population: { $gt: 1600 } }).pretty();


// 2. Display all cities in state “KS”
db.zipdata.find({ state: "KS" }).pretty();


// 3. Display location of city "TIMKEN"
db.zipdata.find(
    { city: "TIMKEN" },
    { _id: 0, city: 1, location: 1 }
).pretty();


// ANALYSIS SECTION (for viva reference)
// ---------------------------
// • Single Field Index improves performance of numeric filters like population > 1600.
// • Composite Index helps queries filtering by both 'state' and 'city'.
// • Multikey Index supports searching inside arrays (like 'nearby' locations).
// • Indexes increase read speed but may slightly slow down write operations.
