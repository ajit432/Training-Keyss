const mysql = require('mysql2');

const db = mysql.createConnection({
    host: 'localhost', // Your database host
    user: 'root',      // Your database username
    password: '',      // Your database password
    database: 'profile' // Your database name
});

db.connect(err => {
    if (err) throw err;
    console.log('Connected to MySQL Database.');
});

module.exports = db;
