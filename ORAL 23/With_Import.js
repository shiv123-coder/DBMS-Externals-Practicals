// MongoDB Practical 23
// Database: BSIOTR

// WINDOWS 10 PRO COMMANDS
// ---------------------------

// Start MongoDB Server
// 'net start MongoDB' starts the MongoDB service (if installed as Windows service)
// 'mongod' runs the MongoDB server daemon manually
// 'mongosh' opens the MongoDB shell interface
net start MongoDB
mongod
mongosh

// UBUNTU COMMANDS
// ---------------------------

// Start MongoDB Service and Verify Status
// 'sudo systemctl start mongodb' starts the MongoDB service
// 'sudo systemctl status mongodb' shows whether MongoDB is active and running
// 'mongo' connects to the MongoDB shell
sudo systemctl start mongodb
sudo systemctl status mongodb
mongo


// DOWNLOAD AND IMPORT DATASET (zips.json)
// ---------------------------

// 'wget' command downloads the JSON dataset directly from MongoDB’s sample data source
wget https://media.mongodb.org/zips.json -O zip.json

// WINDOWS: Download the same file manually and save as C:\MongoPracs\zip.json

// 'mongoimport' imports external JSON data into a MongoDB collection.
// --db specifies the database name, --collection specifies the collection name,
// and --file provides the file path.
mongoimport --db BSIOTR --collection zip --file "C:\MongoPracs\zip.json"

// Ubuntu example
mongoimport --db BSIOTR --collection zip --file zip.json
// or
mongoimport --db BSIOTR --collection zips --file zip.json

// DATABASE SETUP AND VERIFICATION
// ---------------------------

// 'use' switches to a specific database (creates it if it doesn’t exist)
use BSIOTR;

// 'show collections' lists all collections inside the selected database
show collections;

// 'countDocuments()' returns the total number of documents in a collection
db.zip.countDocuments();

// 'findOne().pretty()' displays a single document in formatted (readable) structure
db.zip.findOne().pretty();


// CREATE INDEXES
// ---------------------------

// 'createIndex()' improves the speed of queries that filter or sort by a field.
// 1. Single Field Index on state
db.zip.createIndex({ state: 1 });

// 2. Composite Index on state and city — helps with combined queries
db.zip.createIndex({ state: 1, city: 1 });

// 3. Multikey Index on loc field — used for array fields like geographic coordinates
db.zip.createIndex({ loc: 1 });

// 4. Index on population — helps range queries like greater than (>)
db.zip.createIndex({ pop: 1 });

// 'getIndexes()' shows all indexes currently created in the collection
db.zip.getIndexes();


// FIRE QUERIES AND ANALYZE PERFORMANCE
// ---------------------------

// 'find()' retrieves documents matching a given condition
// 'explain("executionStats")' provides detailed information about how the query executed,
// showing whether it used an index and how efficient it was.

// 1. Display all cities having population above 1600
db.zip.find({ pop: { $gt: 1600 } });
db.zip.find({ pop: { $gt: 1600 } }).explain("executionStats");

// 2. Display all cities in state "KS"
db.zip.find({ state: "KS" });
db.zip.find({ state: "KS" }).explain("executionStats");

// 3. Display location of city "TIMKEN"
db.zip.find({ city: "TIMKEN" }, { loc: 1, _id: 0 });
db.zip.find({ city: "TIMKEN" }).explain("executionStats");


// INDEX SUMMARY
// ---------------------------

// 'getIndexes()' shows all current indexes and their structure
db.zip.getIndexes();

// 'dropIndexes()' removes all user-created indexes, keeping only the default _id_ index
// Useful for resetting or testing query performance without indexes
db.zip.dropIndexes();
