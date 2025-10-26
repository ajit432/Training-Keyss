const db = require('../config/db');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const multer = require('multer');
const path = require('path');
require('dotenv').config();

// Configure Multer for file uploads
const storage = multer.diskStorage({
    destination: (req, file, cb) => {
        cb(null, 'uploads/');  // Save files in 'uploads/' directory
    },
    filename: (req, file, cb) => {
        cb(null, Date.now() + path.extname(file.originalname));  // Unique file name
    }
});
const upload = multer({ storage: storage }).single('profile_image');

// User Registration
exports.register = (req, res) => {
    const { name, email, password } = req.body;

    // Check if the user already exists
    db.query('SELECT * FROM users WHERE email = ?', [email], (err, result) => {
        if (result.length > 0) {
            return res.status(400).json({ message: 'Email already registered' });
        }

        // Hash password before saving
        bcrypt.hash(password, 10, (err, hash) => {
            if (err) return res.status(500).json({ message: 'Error hashing password' });

            // Insert user into database
            db.query('INSERT INTO users (name, email, password) VALUES (?, ?, ?)', 
                [name, email, hash], 
                (err, result) => {
                    if (err) return res.status(500).json({ message: 'Database error' });

                    res.status(201).json({ message: 'User registered successfully' });
                }
            );
        });
    });
};

// User Login
exports.login = (req, res) => {
    const { email, password } = req.body;

    db.query('SELECT * FROM users WHERE email = ?', [email], (err, result) => {
        if (result.length === 0) {
            return res.status(400).json({ message: 'User not found' });
        }

        const user = result[0];

        // Compare passwords
        bcrypt.compare(password, user.password, (err, isMatch) => {
            if (!isMatch) {
                return res.status(400).json({ message: 'Invalid credentials' });
            }

            
            // console.log("✅ User ID from token:", userId);

            // Generate JWT token
            const token = jwt.sign({ id: user.id }, process.env.JWT_SECRET, { expiresIn: '1h' });

            res.json({ message: 'Login successful', token });
        });
    });
};

// Update User Profile (Authenticated)
exports.updateProfile = (req, res) => {
    upload(req, res, (err) => {
        if (err) return res.status(500).json({ message: 'File upload error' });

        const token = req.headers['authorization'];
        if (!token) return res.status(403).json({ message: 'Token required' });

        jwt.verify(token, process.env.JWT_SECRET, (err, decoded) => {
            if (err) return res.status(401).json({ message: 'Invalid token' });

            const userId = decoded.id;
            const { name, email } = req.body;
            const profileImage = req.file ? req.file.filename : null;

            // Update user details
            db.query('UPDATE users SET name = ?, email = ?, profile_image = ? WHERE id = ?', 
                [name, email, profileImage, userId], 
                (err, result) => {
                    if (err) return res.status(500).json({ message: 'Database error' });

                    res.json({ message: 'Profile updated successfully' });
                }
            );
        });
    });
};
