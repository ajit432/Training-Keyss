const db = require('../config/db');
const md5 = require('md5');
const jwt = require('jsonwebtoken');
require('dotenv').config();
 

exports.register = (req, res) => {
    const { firstName, lastName, email, password, phoneNumber } = req.body;
    //! encryptedPassword by md5()
    const encryptedPassword = md5(password);

    // Check if the email already exists
    const checkEmailSql = 'SELECT email FROM users WHERE email = ?';
    db.query(checkEmailSql, [email], (err, results) => {
        if (err) {
            console.error("Database error:", err);
            return res.status(500).json({ message: 'Database error', error: err });
        }

        if (results.length > 0) {
            return res.status(400).json({ message: 'Email is already registered' });
        }

        // If email does not exist, insert the new user
        const sql = 'INSERT INTO users (first_name, last_name, email, password, phone_number) VALUES (?, ?, ?, ?, ?)';
        db.query(sql, [firstName, lastName, email, encryptedPassword, phoneNumber], (err, result) => {
            if (err) {
                console.error("Database error:", err);
                return res.status(500).json({ message: 'Database error', error: err });
            }

            // Create a token for the user after successful registration
            const token = jwt.sign(
                { id: result.insertId, email: email, name: firstName },
                process.env.JWT_SECRET,
                { expiresIn: '1h' }
            );

            return res.status(201).json({ message: 'User registered successfully', accessToken: token });
        });
    });
};


exports.login = (req, res) => {
    const { email, password } = req.body;
    const encryptedPassword = md5(password);

    const sql = 'SELECT id, first_name, email FROM users WHERE email = ? AND password = ?';
    db.query(sql, [email, encryptedPassword], (err, results) => {
        if (err) return res.status(500).json({ message: 'Database error', error: err });
        if (results.length === 0) return res.status(401).json({ message: 'Invalid email or password' });

        const user = results[0];
        
        const token = jwt.sign(
            { id: user.id, email: user.email, name: user.first_name },
            process.env.JWT_SECRET,
            { expiresIn: '1h' }
        );

        // res.json({mass:'Login Succefully'}, token );
        // res.json({ token });
        // res.json({ accessToken: token });
        res.json({ accessToken: token, message: 'Login Successful' });
    });
};


exports.home = (req, res) => { 
        res.json({ message: 'Its The home Page'})
};
exports.test = (req, res) => { 
        // res.json({ message: ' Server Running Sussefully Its The Test'})
        res.send(' Server Running Sussefully Its The Test')
};