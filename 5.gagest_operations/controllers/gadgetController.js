// Import database connection
const db = require('../config/db');

// Add a new gadget
exports.addGadget = (req, res) => {
    const userId = req.user.id; // Extract user ID from token
    const { name, brand, model } = req.body;
    const imagePath = req.file ? `uploads/${req.file.filename}` : null; // Get image path if uploaded

    // Ensure all required fields are provided
    if (!name) {
        return res.status(400).json({ message: 'Gadget name is required' });
    }

    const sql = 'INSERT INTO gadgets (user_id, name, brand, model, image) VALUES (?, ?, ?, ?, ?)';
    db.query(sql, [userId, name, brand, model, imagePath], (err, result) => {
        if (err) return res.status(500).json({ message: 'Database error', error: err });

        res.status(201).json({
            message: 'Gadget added successfully',
            gadget: {
                id: result.insertId,
                user_id: userId,
                name,
                brand,
                model,
                image: imagePath
            }
        });
    });
};

// Get User's Gadget List
exports.getGadgetList = (req, res) => {
    const userId = req.user.id; // Extract user ID from token

    const sql = 'SELECT * FROM gadgets WHERE user_id = ?';
    db.query(sql, [userId], (err, results) => {
        if (err) return res.status(500).json({ message: 'Database error', error: err });
        res.json({ gadgets: results });
    });
};

// Get Single Gadget Info
exports.getGadgetById = (req, res) => {
    const userId = req.user.id;
    const gadgetId = req.params.id; // Get gadget ID from URL

    const sql = 'SELECT * FROM gadgets WHERE id = ? AND user_id = ?';
    db.query(sql, [gadgetId, userId], (err, result) => {
        if (err) return res.status(500).json({ message: 'Database error', error: err });
        if (result.length === 0) return res.status(404).json({ message: 'Gadget not found' });
        res.json(result[0]);
    });
};

// Delete Single Gadget
exports.deleteGadget = (req, res) => {
    const userId = req.user.id;
    const gadgetId = req.params.id;

    const sql = 'DELETE FROM gadgets WHERE id = ? AND user_id = ?';
    db.query(sql, [gadgetId, userId], (err, result) => {
        if (err) return res.status(500).json({ message: 'Database error', error: err });
        if (result.affectedRows === 0) return res.status(404).json({ message: 'Gadget not found or unauthorized' });
        res.json({ message: 'Gadget deleted successfully' });
    });
};

// Delete All Gadgets
exports.deleteAllGadgets = (req, res) => {
    const userId = req.user.id;

    const sql = 'DELETE FROM gadgets WHERE user_id = ?';
    db.query(sql, [userId], (err, result) => {
        if (err) return res.status(500).json({ message: 'Database error', error: err });
        res.json({ message: `Deleted ${result.affectedRows} gadgets successfully` });
    });
};
