const mysql = require('mysql2')


const connection =mysql.createConnection({
    host : 'localhost',
    user : 'root',
    password : '',
    database : 'conn'
});


connection.connect((err)=>{
    if(err){
        console.log('Error connecting to MySQL:',err.message);
        return ;
    }
    console.log('Connected to MySQL database!');
    
});

module.exports = connection;