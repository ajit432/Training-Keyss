const express = require("express");
const router = express.Router();
const authController = require("../controller/authController");
const tokenVerify = require("../middleware/auth");



router.post("/register", authController.register);
router.post("/login", authController.login);
router.get("/profile", tokenVerify.verifyToken ,authController.getProfile);

module.exports = router;
