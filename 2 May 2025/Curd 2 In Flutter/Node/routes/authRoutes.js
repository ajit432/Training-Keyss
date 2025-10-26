const express = require('express')
const route = express.Router()
const authController = require('../controller.js/authController')

route.post('/register', authController.register)

module.exports = route