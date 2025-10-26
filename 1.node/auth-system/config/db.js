const mysql = require('mysql2');

const pool = mysql.createPool({
    host: 'localhost', // database host
    user: 'root',      //   database user
    password: '', //  database password
    database: 'node'  //  database name
}).promise();

module.exports = pool;
