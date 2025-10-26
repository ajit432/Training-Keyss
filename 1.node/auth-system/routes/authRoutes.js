const express = require('express');
const { register, login, dashboard , test } = require('../controllers/authController');
const authMiddleware = require('../middlewares/authMiddleware');
const { validateRegister, validateLogin } = require('../middleware/validationMiddleware');

const router = express.Router();

// router.post('/register', validateRegister, register);
// router.post('/login', validateLogin, login);
// router.get('/dashboard', authMiddleware, dashboard);


router.get('/test', test);
router.post('/register', validateRegister, register);
router.post('/login', validateLogin, login);
router.get('/dashboard', authMiddleware, dashboard);

module.exports = router;
