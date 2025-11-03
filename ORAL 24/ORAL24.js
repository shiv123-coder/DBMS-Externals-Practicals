// MongoDB Practical 24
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
// insertMany() / insertOne() → to insert data
// updateOne() / updateMany() → to modify data
// $set → to add or modify a field
// $all → to match array containing all specified elements
// $exists → to check if a field exists
// sort() + limit() → to control output order and count
// pretty() → for clean output display

// $set → Used to insert or update specific fields in a document
// Example: { $set: { achievements: ["Game Master", "Speed Demon"] } }

// $all → Matches array fields that contain *all* specified elements
// Example: { achievements: { $all: ["Game Master", "Speed Demon"] } }

// $exists → Checks if a field is present in a document
// Example: { achievements: { $exists: true } }

// sort() → Used to arrange documents in ascending (1) or descending (-1) order
// Example: sort({rating: -1})

// limit() → Restricts the number of documents displayed
// Example: limit(3)

// pretty() → Displays results in a well-formatted structure for readability


//  DATABASE & COLLECTION SETUP

// 1. Switch to or create database
use BSIOTR;

// 2. Create Collection ‘games’ and Insert Initial Data
db.createCollection("games");

db.games.insertMany([
    { name: "Valorant", gametype: "FPS", rating: 92 },
    { name: "GTA V", gametype: "Action", rating: 97 },
    { name: "Minecraft", gametype: "Sandbox", rating: 95 },
    { name: "FIFA 24", gametype: "Sports", rating: 90 },
    { name: "PUBG", gametype: "Battle Royale", rating: 88 }
]);

// QUERIES

// 1. Display all games
db.games.find().pretty();

// 2. Display the 3 highest rated games
// sort() arranges results by rating in descending order
// limit(3) restricts the output to top 3 games
db.games.find().sort({ rating: -1 }).limit(3).pretty();

// 3. Update two favourite games to have achievements
// $set adds a new array field “achievements” to the selected games
db.games.updateOne(
    { name: "Valorant" },
    { $set: { achievements: ["Game Master", "Speed Demon"] } }
);

db.games.updateOne(
    { name: "GTA V" },
    { $set: { achievements: ["Game Master", "Speed Demon"] } }
);

// 4. Find games that have BOTH “Game Master” and “Speed Demon” achievements
// $all ensures the array contains both values
db.games.find({ achievements: { $all: ["Game Master", "Speed Demon"] } }).pretty();

// Alternative using $and and $elemMatch
db.games.find({
    $and: [
        { achievements: { $elemMatch: { $eq: "Game Master" } } },
        { achievements: { $elemMatch: { $eq: "Speed Demon" } } }
    ]
}).pretty();

// 5. Find all games that have achievements
// $exists:true checks if the “achievements” field exists
db.games.find({ achievements: { $exists: true } }).pretty();
