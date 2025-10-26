const express = require('express');
const router = express.Router();
const gadgetController = require('../controller/gadgetController');
const { verifyToken } = require('../middleware/authMiddleware');

// All gadget routes require token verification
router.post('/', verifyToken, gadgetController.addGadget);
router.get('/', verifyToken, gadgetController.getAllGadgets);
router.get('/:id', verifyToken, gadgetController.getGadgetById);
router.put('/:id', verifyToken, gadgetController.updateGadget);
router.delete('/:id', verifyToken, gadgetController.deleteGadget);
router.delete('/', verifyToken, gadgetController.deleteAllGadgets);

module.exports = router;
