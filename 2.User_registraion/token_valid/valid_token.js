// Middleware to authenticate JWT token
const jwt = require('jsonwebtoken');
require('dotenv').config();
exports.authenticateToken = (req, res, next) => {
    const token = req.header('Authorization');

    if (!token) return res.status(401).json({ message: 'Access Denied. No token provided' });

    jwt.verify(token, process.env.JWT_SECRET, (err, user) => {
        if (err) return res.status(403).json({ message: 'Invalid Token' });

        req.user = user; // Store user details in request object
        next();
    });
};