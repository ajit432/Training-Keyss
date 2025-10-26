const express = require('express');
const router = express.Router();
const verifyToken = require('../middleware/authMiddleware'); // Token verification middleware
const gadgetController = require('../controller/gadgetController');

// Get all gadgets of the logged-in user 1
//! Working
router.get('/', verifyToken, gadgetController.getGadgets);

// Add a new gadget 2
//! Working
router.post('/add', verifyToken, gadgetController.addGadget);

// Update a specific gadget 3
//! Working
router.put('/:id', verifyToken, gadgetController.updateGadget);
// Delete all gadgets of a user 4
//! Working
router.delete("/washim",verifyToken,gadgetController.deleteAllGadgets);
// Delete a specific gadget 5
//! Working
router.delete('/:id', verifyToken, gadgetController.deleteGadget);

module.exports = router;
