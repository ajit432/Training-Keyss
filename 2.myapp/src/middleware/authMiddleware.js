const mymiddleware = (req, res, next) => {
    const token = req.headers.authorization;
    if (!token) {
        return res.status(401).json({ msg: "Unauthorized" });
    }
    next();
};

module.exports = mymiddleware;
