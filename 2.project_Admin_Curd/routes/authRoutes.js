const express = require("express");
const { register, login } = require("../controller/authController");

const router = express.Router();

// Routes for authentication
router.post("/register", register); // Register user
router.post("/login", login); // Login user

module.exports = router;
