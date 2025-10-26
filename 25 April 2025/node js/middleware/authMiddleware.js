const jwt = require('jsonwebtoken');

module.exports = function (req, res, next) {
  const authHeader = req.headers['authorization'];

  if (!authHeader || !authHeader.startsWith('Bearer ')) {
    return res.status(403).send('Token required');
  }

  const token = authHeader.split(' ')[1]; // ✅ Extract only the token part

  jwt.verify(token, process.env.JWT_SECRET, (err, decoded) => {
    console.log("✅ 1stttt Token verified:", decoded); //!
    if (err) return res.status(401).send('Invalid Token');
    req.user = decoded; // ✅ Stores user info (e.g. req.user.id)
    console.log("Ajit:", req.user); 

    next();
  });
};
