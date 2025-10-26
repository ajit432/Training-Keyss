const pool = require('../config/db');
const jwt = require('jsonwebtoken');
const md5 = require('md5');

const JWT_SECRET = 'Ajit@123'; // Directly define your JWT secret key

exports.register = async (req, res) => {
    const { first_name, last_name, email, password, phone } = req.body;
    try {
        const [userExists] = await pool.query('SELECT * FROM users WHERE email = ?', [email]);
        if (userExists.length > 0) {
            return res.status(400).json({ message: 'Email already in use' });
        }
        //! hashedPassword by md5
        const hashedPassword = md5(password);
        await pool.query(
            'INSERT INTO users (first_name, last_name, email, password, phone) VALUES (?, ?, ?, ?, ?)', 
            [first_name, last_name, email, hashedPassword, phone]
        );

        res.status(201).json({ message: 'User registered successfully' });
    } catch (error) {
        res.status(500).json({ message: 'Server error', error });
    }
};

exports.login = async (req, res) => {
    const { email, password } = req.body;
    try {
        const hashedPassword = md5(password);
        const [user] = await pool.query('SELECT * FROM users WHERE email = ? AND password = ?', [email, hashedPassword]);

        if (user.length === 0) {
            return res.status(400).json({ message: 'Invalid email or password' });
        }

        //! Create The TOKEN
        //1. jwt.sign(payload, secret_key, options) =>The jwt.sign() function is used to create a JWT.
        //2. payload: { id: user[0].id, email: user[0].email } . The payload contains user information that will be embedded in the token. like { id: user[0].id, email: user[0].email }
        //3. options: { expiresIn: '1h' }
        const token = jwt.sign({ id: user[0].id, email: user[0].email }, JWT_SECRET, { expiresIn: '1h' });

        res.json({ message: 'Login successful', token });
    } catch (error) {
        res.status(500).json({ message: 'Server error', error });
    }
};

exports.dashboard = (req, res) => {
    res.json({ message: `Welcome to the dashboard, ${req.user.email}` });
};


exports.test = (req, res) => {
    res.json({ message: "Server Is Running" });
};
