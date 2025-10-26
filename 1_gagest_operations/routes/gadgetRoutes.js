const express = require('express');
const router = express.Router();
const gadgetController = require('../controllers/gadgetController');

// Routes
router.post('/add_gadgets', gadgetController.addGadget);  // Add gadget
router.get('/all_gadgets', gadgetController.getGadgets);  // Get all gadgets
router.get('/single_gadgets/:id', gadgetController.getGadgetById);  // Get single gadget
router.delete('/delete_gadgets/:id', gadgetController.deleteGadget);  // Delete gadget
router.delete('/all_delete_gadgets', gadgetController.deleteAllGadgets);  // Delete all gadgets

module.exports = router;
