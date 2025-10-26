const mysql = require('mysql2');

const db = mysql.createConnection({
    host: 'localhost',
    user: 'root',
    password: '', // Your MySQL password
    database: 'flutter_auth'
});

db.connect((err) => {
    if (err) throw err;
    console.log('MySQL Connected');
});

module.exports = db;
