const express = require('express');
const router = express.Router();
const gadgetController = require('../controllers/gadgetController');
const authMiddleware = require('../middleware/authMiddleware');
const upload = require('../middleware/uploadMiddleware'); // ✅ Import upload middleware

router.post('/gadgets', authMiddleware, upload.single('image'), gadgetController.addGadget); // ✅ Fix upload middleware
router.get('/gadgets', authMiddleware, gadgetController.getGadgetList); // Get all gadgets
router.get('/gadgets/:id', authMiddleware, gadgetController.getGadgetById); // Get specific gadget
router.delete('/gadgets/:id', authMiddleware, gadgetController.deleteGadget); // Delete specific gadget
router.delete('/gadgets', authMiddleware, gadgetController.deleteAllGadgets); // Delete all gadgets

module.exports = router;
