const express = require("express");
const jwt = require("jsonwebtoken");

const app = express();
app.use(express.json()); // Allows handling JSON requests

const SECRET_KEY = "rupa@123"; // Keep this secret in environment variables

// Dummy user (In real projects, use a database)
const user = { id: 1, username: "Rupa", password: "password123" };

// Login Route
app.post("/login", (req, res) => {
    const { username, password } = req.body;
    // const { username, password } = user;

    // Validate input
    if (!username || !password) {
        return res.status(400).json({ message: "Username and password are required" });
    }

    // Check credentials
    if (username === user.username && password === user.password) {
        // Generate JWT token
        const token = jwt.sign({ id: user.id, username: user.username }, SECRET_KEY, { expiresIn: "1h" });

        return res.json({ message: "Login successful", token });
    } else {
        return res.status(401).json({ message: "Invalid credentials" });
    }
});

const PORT = 3000;
app.listen(PORT, () => console.log(`Server running on port ${PORT}`));
