const db = require('../config/db');

// Add a new gadget
exports.addGadget = (req, res) => {
  const { name, brand, description } = req.body;
  const userId = req.user.id;

  if (!name || !brand) {
    return res.status(400).json({ message: 'Name and brand are required' });
  }

  const query = 'INSERT INTO gadgets (user_id, name, brand, description) VALUES (?, ?, ?, ?)';
  db.query(query, [userId, name, brand, description || ''], (err, result) => {
    if (err) return res.status(500).json({ message: 'Database error', error: err });

    res.status(200).json({ message: 'Gadget added successfully', gadgetId: result.insertId });
  });
};

// Get all gadgets of logged-in user
exports.getAllGadgets = (req, res) => {
  const userId = req.user.id;

  const query = 'SELECT * FROM gadgets WHERE user_id = ?';
  db.query(query, [userId], (err, results) => {
    if (err) return res.status(500).json({ message: 'Database error', error: err });

    res.status(200).json({ gadgets: results });
  });
};

// Get single gadget by ID
exports.getGadgetById = (req, res) => {
  const userId = req.user.id;
  const gadgetId = req.params.id;

  const query = 'SELECT * FROM gadgets WHERE id = ? AND user_id = ?';
  db.query(query, [gadgetId, userId], (err, results) => {
    if (err) return res.status(500).json({ message: 'Database error', error: err });

    if (results.length === 0) {
      return res.status(404).json({ message: 'Gadget not found' });
    }

    res.status(200).json({ gadget: results[0] });
  });
};

// Update a gadget
exports.updateGadget = (req, res) => {
  const { name, brand, description } = req.body;
  const userId = req.user.id;
  const gadgetId = req.params.id;

  if (!name || !brand) {
    return res.status(400).json({ message: 'Name and brand are required' });
  }

  const query = 'UPDATE gadgets SET name = ?, brand = ?, description = ? WHERE id = ? AND user_id = ?';
  db.query(query, [name, brand, description || '', gadgetId, userId], (err, result) => {
    if (err) return res.status(500).json({ message: 'Database error', error: err });

    if (result.affectedRows === 0) {
      return res.status(404).json({ message: 'Gadget not found or you do not have permission' });
    }

    res.status(200).json({ message: 'Gadget updated successfully' });
  });
};

// Delete a specific gadget
exports.deleteGadget = (req, res) => {
  const userId = req.user.id;
  const gadgetId = req.params.id;

  const query = 'DELETE FROM gadgets WHERE id = ? AND user_id = ?';
  db.query(query, [gadgetId, userId], (err, result) => {
    if (err) return res.status(500).json({ message: 'Database error', error: err });

    if (result.affectedRows === 0) {
      return res.status(404).json({ message: 'Gadget not found or you do not have permission' });
    }

    res.status(200).json({ message: 'Gadget deleted successfully' });
  });
};

// Delete all gadgets of logged-in user
exports.deleteAllGadgets = (req, res) => {
  const userId = req.user.id;

  const query = 'DELETE FROM gadgets WHERE user_id = ?';
  db.query(query, [userId], (err, result) => {
    if (err) return res.status(500).json({ message: 'Database error', error: err });

    res.status(200).json({ message: 'All gadgets deleted successfully' });
  });
};
