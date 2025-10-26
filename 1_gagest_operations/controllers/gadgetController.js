const db = require('../config/db');

// ✅ 1. Save a new gadget
exports.addGadget = async (req, res) => {
    try {
        const { user_id, name, type, brand } = req.body;

        // Ensure all required fields are provided
        if (!user_id || !name || !type) {
            return res.status(400).json({ message: 'All fields are required' });
        }

        // Insert into database
        const [result] = await db.query(
            'INSERT INTO gadgets (user_id, name, type, brand) VALUES (?, ?, ?, ?)',
            [user_id, name, type, brand]
        );
        console.log(result);
        

        res.status(201).json({ message: `Gadget added ${name}` , id: result.affectedRows , id2 : result});
    } catch (error) {
        res.status(500).json({ message: 'Database error', error });
    }
};

// ✅ 2. Get all gadgets for a user
exports.getGadgets = async (req, res) => {
    try {
        // const { user_id } = req.query;
        const { user_id } = req.params;
        console.log(req);
        

        if (!user_id) {
            return res.status(400).json({ message: 'User ID is required' });
        }

        const [gadgets] = await db.query(
            'SELECT * FROM gadgets WHERE user_id = ?',
            [user_id]
        );

        res.json(gadgets);
    } catch (error) {
        res.status(500).json({ message: 'Database error', error });
    }
};

// ✅ 3. Get a specific gadget by ID
exports.getGadgetById = async (req, res) => {
    try {
        const { id } = req.params;

        const [gadget] = await db.query(
            'SELECT * FROM gadgets WHERE id = ?',
            [id]
        );

        if (gadget.length === 0) {
            return res.status(404).json({ message: 'Gadget not found' });
        }

        res.json(gadget[0]);
    } catch (error) {
        res.status(500).json({ message: 'Database error', error });
    }
};

// ✅ 4. Delete a specific gadget
exports.deleteGadget = async (req, res) => {
    try {
        const { id } = req.params;

        const [result] = await db.query(
            'DELETE FROM gadgets WHERE id = ?',
            [id]
        );

        if (result.affectedRows === 0) {
            return res.status(404).json({ message: 'Gadget not found' });
        }

        res.json({ message: 'Gadget deleted' , name : id });
    } catch (error) {
        res.status(500).json({ message: 'Database error', error });
    }
};

// ✅ 5. Delete all gadgets for a user
exports.deleteAllGadgets = async (req, res) => {
    try {
        const { user_id } = req.body;
        // const { user_id } = req.params;

        if (!user_id) {
            return res.status(400).json({ message: 'User ID is required' });
        }

        const [result] = await db.query(
            'DELETE FROM gadgets WHERE user_id = ?',
            [user_id]
        );

        res.json({ message: `${result.affectedRows} gadgets deleted` });
    } catch (error) {
        res.status(500).json({ message: 'Database error', error });
    }
};
