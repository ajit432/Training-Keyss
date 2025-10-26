const db = require("../config/db");

/**
 * @desc Add a new gadget
 * @route POST /api/gadgets
 * @access Protected (Only authenticated users)
 */
exports.addGadget = (req, res) => {
    const { name, type, brand } = req.body;
    const userId = req.user.id; // Extracted from token in authMiddleware

    if (!name || !type) {
        return res.status(400).json({ message: "Gadget name and type are required" });
    }

    const insertGadgetQuery = "INSERT INTO gadgets (user_id, name, type, brand) VALUES (?, ?, ?, ?)";
    db.query(insertGadgetQuery, [userId, name, type, brand], (err, result) => {
        if (err) return res.status(500).json({ message: "Database error" });

        res.status(201).json({ message: "Gadget added successfully", affectedRows: result.affectedRows ,gadgetId : result.insertId });
    });
};

/**
 * @desc Get all gadgets for the logged-in user
 * @route GET /api/gadgets
 * @access Protected (Only authenticated users)
 */
exports.getUserGadgets = (req, res) => {
    const userId = req.user.id;

    const getGadgetsQuery = "SELECT * FROM gadgets WHERE user_id = ?";
    db.query(getGadgetsQuery, [userId], (err, results) => {
        if (err) return res.status(500).json({ message: "Database error" });

        res.json({ gadgets: results });
    });
};

/**
 * @desc Get a single gadget by ID
 * @route GET /api/gadgets/:id
 * @access Protected (Only authenticated users)
 */
exports.getGadgetById = (req, res) => {
    const userId = req.user.id;
    const gadgetId = req.params.id;

    const getGadgetQuery = "SELECT * FROM gadgets WHERE id = ? AND user_id = ?";
    db.query(getGadgetQuery, [gadgetId, userId], (err, result) => {
        if (err) return res.status(500).json({ message: "Database error" });

        if (result.length === 0) {
            return res.status(404).json({ message: "Gadget not found" });
        }

        res.json(result[0]);
    });
};

/**
 * @desc Delete a single gadget
 * @route DELETE /api/gadgets/:id
 * @access Protected (Only authenticated users)
 */
exports.deleteGadget = (req, res) => {
    const userId = req.user.id;
    const gadgetId = req.params.id;

    const deleteGadgetQuery = "DELETE FROM gadgets WHERE id = ? AND user_id = ?";
    db.query(deleteGadgetQuery, [gadgetId, userId], (err, result) => {
        if (err) return res.status(500).json({ message: "Database error" });

        if (result.affectedRows === 0) {
            return res.status(404).json({ message: "Gadget not found" });
        }

        res.json({ message: "Gadget deleted successfully" });
    });
};

/**
 * @desc Delete all gadgets for the logged-in user
 * @route DELETE /api/gadgets
 * @access Protected (Only authenticated users)
 */
exports.deleteAllGadgets = (req, res) => {
    const userId = req.user.id;

    const deleteAllQuery = "DELETE FROM gadgets WHERE user_id = ?";
    db.query(deleteAllQuery, [userId], (err, result) => {
        if (err) return res.status(500).json({ message: "Database error" });

        res.json({ message: "All gadgets deleted successfully" });
    });
};

