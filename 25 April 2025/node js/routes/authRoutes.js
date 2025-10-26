const express = require('express');
const router = express.Router();
const { register, login, profile } = require('../controller/authController');
const auth = require('../middleware/authMiddleware');// Check The Token Is valid or Not

router.post('/register', register);
router.post('/login', login);
router.get('/profile', auth, profile);

module.exports = router;
