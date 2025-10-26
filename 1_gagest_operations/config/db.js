const mysql = require('mysql2');
require('dotenv').config();

// Create a connection pool to optimize performance
const pool = mysql.createPool({
  host: process.env.DB_HOST,  // Database host (localhost)
  user: process.env.DB_USER,  // Database user
  password: process.env.DB_PASS,  // Database password
  database: process.env.DB_NAME,  // Database name
  connectionLimit: 10,  // Maximum connections
});

// Promisify the pool for async/await support
// is used to convert the MySQL connection pool into a Promise-based version.
// By default, mysql2 uses callback-based methods for queries so that we convert into promise
const promisePool = pool.promise(); 

module.exports = promisePool;
