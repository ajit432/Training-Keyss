const db = require('../config/db');
const bcrypt = require('bcryptjs')
const jwt = require('jsonwebtoken')


//! ================================== user Register ========================================
exports.register =(req , res)=>{
const {fullname,email,password} = req.body;

if(!fullname || !email  || !password){
    return res.status(400).json({message : "All fields are rwquired"});
}

db.query('SELECT * FROM users WHERE email = ?',[email], (err , result) =>{
    if (result.length > 0 ){
        return res.status(400).json({ message: 'User already exists' });
    } else{
        bcrypt.hash(password, 10, (err , hash)=>{
            if (err) throw err;

            db.query("INSERT INTO users(fullname , email , password) VALUES(?,?,?)" , [fullname, email , hash], (err , result) => {
                if (err) throw err;
                return res.status(201).json({ message: 'User registered successfully' });

            });
        });
    };
})









}