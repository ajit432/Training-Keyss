const mysql = require("mysql2");
const conn = mysql.createConnection({
  host: "localhost",
  user: "root",
  password: "",
  database: "flutter_auth3_2may",
});

conn.connect((err) => {
  if (err) throw err;
  console.log("MySQL Connected succefully");
  console.log("---------------------------------------------");
});

module.exports = conn;
