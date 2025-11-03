// Do import steps same as the ORAL 23
// DATABASE SETUP AND VERIFICATION

// 'use' switches to the database named BSIOTR
use BSIOTR;

// 'show collections' lists all available collections in the database
show collections;

// 'countDocuments()' returns the total number of records/documents
db.zip.countDocuments();

// 'findOne().pretty()' displays one document from the collection in formatted style
db.zip.findOne().pretty();


// MAPREDUCE OPERATION

// 1. Find total population in each state using MapReduce

// MapReduce is a two-phase aggregation process:
// - The map function emits key-value pairs.
// - The reduce function aggregates the emitted values for each key.

// 'mapFunction' emits each state's population with 'state' as the key and 'pop' as the value

var mapFunction = function() {
    emit(this.state, this.pop);
};

// 'reduceFunction' receives all populations for a state and returns their total using Array.sum()

var reduceFunction = function(state, populations) {
    return Array.sum(populations);
};

// 'db.zip.mapReduce()' executes MapReduce operation on the 'zip' collection.
// Parameters: map function, reduce function, and output collection name.

db.zip.mapReduce(
    mapFunction,
    reduceFunction,
    { out: "state_population_total" }
);

// VERIFY AND DISPLAY RESULTS
// 'find()' fetches documents from the result collection
// 'sort({_id: 1})' arranges output alphabetically by state name
// 'pretty()' formats the display output

db.state_population_total.find().sort({ _id: 1 }).pretty();


// VERIFY RESULT COUNT AND SAMPLE OUTPUT
// 'countDocuments()' shows total number of states generated as result

db.state_population_total.countDocuments();

// 'limit(5)' restricts output to first 5 documents for sample preview

db.state_population_total.find().limit(5).pretty();


// CLEANUP (OPTIONAL)
// 'drop()' removes the output collection created by MapReduce

db.state_population_total.drop();
