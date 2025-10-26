// Import required modules
const express = require('express'); // Express framework for creating API
const mysql = require('mysql2'); // MySQL library for database connection
const multer = require('multer'); // Multer for handling image uploads
const path = require('path'); // Path module to manage file paths
require('dotenv').config(); // Load environment variables from .env file

// Initialize Express app
const app = express();
app.use(express.json()); // Middleware to parse JSON request body
//! ----------------------------------------------------------------------------------------------------------
// Database connection configuration
const db = mysql.createConnection({
    host: process.env.DB_HOST, // Database host (from .env file)
    user: process.env.DB_USER, // Database username
    password: process.env.DB_PASS, // Database password
    database: process.env.DB_NAME // Database name
});

// Connect to MySQL database
db.connect(err => {
    if (err) {
        console.error('Database connection failed:', err);
        return;
    }
    console.log('Connected to MySQL database');
});
//! -----------------------------------------------------------------------------------------------------
// Configure multer for image storage
const storage = multer.diskStorage({
    destination: './uploads/', // Folder where images will be saved
    filename: (req, file, cb) => {
        cb(null, file.fieldname + '-' + Date.now() + path.extname(file.originalname));
    }
});
const upload = multer({ storage: storage });

// API endpoint to save user gadget information
app.post('/gadgets', upload.single('image'), (req, res) => {
    const { user_id, name, type, brand, serial_number } = req.body; // Extract gadget details from request body
    const imagePath = req.file ? req.file.filename : null; // Save uploaded image filename

    // SQL query to insert gadget into database
    const sql = 'INSERT INTO gadgets (user_id, name, type, brand, serial_number, image) VALUES (?, ?, ?, ?, ?, ?)';
    const values = [user_id, name, type, brand, serial_number, imagePath];

    db.query(sql, values, (err, result) => {
        
        
        if (err) {
            console.error('Error inserting gadget:', err);
            return res.status(500).json({ error: 'Database error' });
        }
        res.status(201).json({ message: 'Gadget saved successfully', gadget_id: result.insertId, abc:name });
        console.log("ggggg");
    });
});

// Start the server
const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
    console.log(`Server running on port ${PORT}`);
});
