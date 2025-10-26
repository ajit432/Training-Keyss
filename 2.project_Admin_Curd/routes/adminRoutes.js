const express = require("express");
const { getAllUsers, deleteUser, deleteAllUsers } = require("../controller/adminController");
const { protect, adminOnly } = require("../middleware/authMiddleware");

const router = express.Router();

// Admin routes
router.get("/users", protect, adminOnly, getAllUsers); // Get all users with gadget count
router.delete("/users/:id", protect, adminOnly, deleteUser); // Delete a specific user and their gadgets
router.delete("/users", protect, adminOnly, deleteAllUsers); // Delete all users and gadgets

module.exports = router;
