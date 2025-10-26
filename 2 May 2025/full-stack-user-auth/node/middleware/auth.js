const jwt = require("jsonwebtoken");
const { head } = require("../routes/authRoutes");



verifyToken = (req, res, next) => {
  const authHeader = req.headers.authorization;

  if (!authHeader || !authHeader.startsWith("Bearer ")) {
    return res.status(401).json({ message: "Authorization token missing or malformed" });
  }

  const token = authHeader.split(" ")[1];

  try {
    const decoded = jwt.verify(token, process.env.JWT_SECRET);
    req.user = decoded; // Store user info for later use
    // return res.status(403).json({ message: decoded  });
    
    next();
  } catch (err) {
    return res.status(403).json({ message: "Invalid or expired token" });
  }
  
  next();
};

module.exports = {
  verifyToken
}
