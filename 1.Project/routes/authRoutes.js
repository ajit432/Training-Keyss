const express = require("express");
const { register, login, dashboard } = require("../controllers/authController");
const authenticateUser = require("../middlewares/authMiddleware");
const validateUserInput = require("../middlewares/validation");

const router = express.Router();

router.post("/register", validateUserInput, register);
router.post("/login", login);
router.get("/dashboard", authenticateUser, dashboard);

module.exports = router;
