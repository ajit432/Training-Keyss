const mysql = require("mysql2");
const dotenv = require("dotenv");

dotenv.config();

// Create a connection to MySQL
const db = mysql.createConnection({
    host: process.env.DB_HOST, // Database host
    user: process.env.DB_USER, // Database username
    password: process.env.DB_PASSWORD, // Database password
    database: process.env.DB_NAME // Database name
});

// Connect to MySQL
db.connect((err) => {
    if (err) {
        console.error("Database connection failed: " + err.message);
        return;
    }
    console.log("Connected to MySQL database.:  http://localhost:3000/api/auth/");
});

module.exports = db;
