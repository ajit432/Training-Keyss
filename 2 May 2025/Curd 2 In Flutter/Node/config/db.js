const mysql = require('mysql2');
const Connection = mysql.createConnection({
    host : 'localhost',
    user : 'root',
    password: '',
    database : 'flutter_auth3'
});


Connection.connect ((err)=>{
    if (err){
        console.log(`Error`+ err);
    }
    console.log("Connect to database");
    
});

module.exports = Connection