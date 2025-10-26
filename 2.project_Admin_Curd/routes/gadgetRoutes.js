const express = require("express");
const { addGadget, getUserGadgets, getGadgetById, deleteGadget, deleteAllGadgets } = require("../controller/gadgetController");
const { protect } = require("../middleware/authMiddleware");

const router = express.Router();

// Routes for gadgets
router.post("/", protect, addGadget); // Add a gadget
router.get("/", protect, getUserGadgets); // Get all gadgets for a user
router.get("/:id", protect, getGadgetById); // Get a specific gadget by ID
router.delete("/:id", protect, deleteGadget); // Delete a single gadget
router.delete("/", protect, deleteAllGadgets); // Delete all gadgets for a user

module.exports = router;
