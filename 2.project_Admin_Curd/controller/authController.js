const db = require("../config/db");
const bcrypt = require("bcryptjs");
const jwt = require("jsonwebtoken");
const dotenv = require("dotenv");

dotenv.config();

/**
 * //@desc  Register a new user
 * //@route POST /api/auth/register
 */
exports.register = (req, res) => {
    const { name, email, password, role } = req.body;

    if (!name || !email || !password) {
        return res.status(400).json({ message: "All fields are required" });
    }

    // Validate role (ensure only 'user' or 'admin' is allowed)
    const userRole = role && ['user', 'admin'].includes(role) ? role : 'user';

    // Check if user already exists
    const checkUserQuery = "SELECT * FROM users WHERE email = ?";
    db.query(checkUserQuery, [email], (err, result) => {
        if (err) return res.status(500).json({ message: "Database error" });

        if (result.length > 0) {
            return res.status(400).json({ message: "User already exists" });
        }

        // Hash the password before saving
        bcrypt.hash(password, 10, (err, hashedPassword) => {
            if (err) return res.status(500).json({ message: "Error hashing password" });

            // Insert new user with role
            const insertUserQuery = "INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, ?)";
            db.query(insertUserQuery, [name, email, hashedPassword, userRole], (err, result) => {
                console.log(insertUserQuery);
                
                if (err) return res.status(500).json({ message: "Error registering user" });

                res.status(201).json({ message: "User registered successfully", role: userRole });

                console.log("Received role:", role, "Final role:", userRole);

            });
        });
    });
};


/**
 * //@desc Login user and get JWT token
 * //@route POST /api/auth/login
 */
exports.login = (req, res) => {
    const { email, password } = req.body;

    if (!email || !password) {
        return res.status(400).json({ message: "All fields are required" });
    }

    const getUserQuery = "SELECT * FROM users WHERE email = ?";
    db.query(getUserQuery, [email], (err, result) => {
        if (err) return res.status(500).json({ message: "Database error" });

        if (result.length === 0) {
            return res.status(401).json({ message: "Invalid email or password" });
        }

        // console.log(result);
        const user = result[0];
        // console.log("______________________________");
        
        // console.log(result);
        


        // Compare password with hashed password
        bcrypt.compare(password, user.password, (err, isMatch) => {
            if (err) return res.status(500).json({ message: "Error comparing passwords" });

            if (!isMatch) {
                return res.status(401).json({ message: "Invalid email or password" });
            }

            // Generate JWT token
            const token = jwt.sign({ id: user.id, role: user.role }, process.env.JWT_SECRET, { expiresIn: "1h" });

            res.json({ message: "Login successful", token , res : result});
        });
    });
};
