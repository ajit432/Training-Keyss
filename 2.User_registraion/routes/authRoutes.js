const express = require('express');
const router = express.Router();

const authController = require('../controllers/authController');
const validateRegistration = require('../middleware/validateRegistration');
const validateToken = require('../token_valid/valid_token');

router.get('/test', authController.test);
router.post('/register', validateRegistration, authController.register);
router.post('/login', authController.login);
router.get('/home',validateToken.authenticateToken, authController.home);

module.exports = router;
