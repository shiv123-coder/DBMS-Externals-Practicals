
// 1. Switch to or create database
use library;

// 2. Create collection 'books'
db.books.drop();    // for any duplicates you can solve by his command 

db.createCollection("books");

// 3. Insert book documents
db.books.insertMany([
    { title: "Python Basics", author: "John Miller", pages: 180 },
    { title: "MongoDB Guide", author: "Amit Patel", pages: 275 },
    { title: "Data Structures", author: "Sneha Rao", pages: 230 },
    { title: "Cloud Computing", author: "Priya Singh", pages: 310 },
    { title: "Operating Systems", author: "Raj Kumar", pages: 290 },
    { title: "HTML & CSS", author: "Meena Sharma", pages: 150 }
]);


// QUERIES

// 1. Find the number of books having less than 250 pages (Small)
//    and greater than 250 pages (Big) using MapReduce.

// Map function emits key as "Small" or "Big" based on pages count.
var mapBooks = function() {
    if (this.pages < 250)
        emit("Small Books", 1);
    else
        emit("Big Books", 1);
};

// Reduce function adds the total count of each group.
var reduceBooks = function(key, values) {
    return Array.sum(values);
};

// Execute MapReduce and store output in 'book_size_count'
db.books.mapReduce(
    mapBooks,
    reduceBooks,
    { out: "book_size_count" }
);

// Display formatted result
db.book_size_count.find().pretty();


// AGGREGATION ALTERNATIVE (For Viva Reference) Optional
db.books.aggregate([
    {
        $group: {
            _id: {
                $cond: [{ $lt: ["$pages", 250] }, "Small Books", "Big Books"]
            },
            TotalBooks: { $sum: 1 }
        }
    }
]);
