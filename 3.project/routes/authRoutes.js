const express = require("express");
const { register, login, home } = require("../controllers/authController");
const { validateRegister } = require("../middleware/validationMiddleware");
const { verifyToken } = require("../middleware/authMiddleware");

const router = express.Router();

router.post("/register", validateRegister, register);
router.post("/login", login);
router.get("/home", verifyToken, home);

module.exports = router;
