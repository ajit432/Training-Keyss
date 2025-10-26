const mysql = require('mysql');

const db = mysql.createConnection({
  host: 'localhost',
  user: 'root',
  password: '',
  database: 'flutter_auth1', 
});

db.connect((err) => {
  if (err) throw err;
  console.log('Connected to MySQL Database');
  console.log('---------------------------------------------');
});

module.exports = db;
