const db = require('../config/db');
const bcrypt = require('bcrypt');
const jwt = require('jsonwebtoken');

// Register
exports.register = async (req, res) => {
    const { full_name, email, password } = req.body;

    const hashedPassword = await bcrypt.hash(password, 10);

    const sql = 'INSERT INTO users (full_name, email, password) VALUES (?, ?, ?)';
    db.query(sql, [full_name, email, hashedPassword], (err, result) => {
        if (err) return res.status(400).json({ message: 'User already exists' });
        res.status(201).json({ message: 'User registered' });
    });
};

// Login
exports.login = (req, res) => {
    const { email, password } = req.body;

    const sql = 'SELECT * FROM users WHERE email = ?';
    db.query(sql, [email], async (err, results) => {
        if (err || results.length === 0) return res.status(400).json({ message: 'User not found' });

        const user = results[0];
        const match = await bcrypt.compare(password, user.password);
        if (!match) return res.status(401).json({ message: 'Wrong password' });

        const token = jwt.sign({ id: user.id }, 'Ajit123', { expiresIn: '1h' });

        // Save token to DB
        db.query('UPDATE users SET token = ? WHERE id = ?', [token, user.id]);
        res.json({ token });
    });
};

// Profile
exports.getProfile = (req, res) => {
    const sql = 'SELECT full_name, email FROM users WHERE id = ?';
    db.query(sql, [req.user.id], (err, result) => {
        if (err) return res.status(500).json({ message: 'Error fetching profile' });
        res.json(result[0]);
    });
};
