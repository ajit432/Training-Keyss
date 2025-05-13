const db = require("../config/db");
const bcrypt = require("bcryptjs");
const jwt = require("jsonwebtoken");
const hashPassword = require("../utils/hashPassword");
require("dotenv").config();

// Register User
exports.register = async (req, res) => {
    const { first_name, last_name, email, phone_number, password } = req.body;

    try {
        const hashedPassword = await hashPassword(password);

        db.query(
            "INSERT INTO users (first_name, last_name, email, phone_number, password) VALUES (?, ?, ?, ?, ?)",
            [first_name, last_name, email, phone_number, hashedPassword],
            (err, result) => {
                if (err) return res.status(500).json({ message: "Database error", error: err });
                res.status(201).json({ message: "User registered successfully" });
            }
        );
    } catch (error) {
        res.status(500).json({ message: "Server error", error });
    }
};

// Login User
exports.login = (req, res) => {
    const { email, password } = req.body;

    db.query("SELECT * FROM users WHERE email = ?", [email], async (err, results) => {
        if (err || results.length === 0) return res.status(400).json({ message: "Invalid credentials" });

        const user = results[0];
        const passwordMatch = await bcrypt.compare(password, user.password);

        if (!passwordMatch) return res.status(400).json({ message: "Invalid credentials" });

        const token = jwt.sign({ id: user.id }, process.env.JWT_SECRET, { expiresIn: "1h" });

        res.json({ message: "Login successful", token });
    });
};

// Dashboard (Protected Route)
exports.dashboard = (req, res) => {
    res.json({ message: "Welcome to your dashboard!", user: req.user });
};
