// const express = require('express');
// const { getmyuser, createmyuser } = require('../controllers/userController');

// const path = express.Router();

// path.get('/',getmyuser)
// path.post('/', createmyuser )

// module.export = path ;

const express = require('express');
const { getmyuser, createmyuser } = require('../controllers/userController');
const router = express.Router();

// Example Route
router.get('/', (req, res) => {
    res.send('User route working!');
});
router.get('/getUSer', getmyuser);
router.get('/abc', createmyuser);


// Exporting the Router (✅ This is Correct)
module.exports = router;
