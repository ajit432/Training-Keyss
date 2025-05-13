const validator = require("validator");

// Middleware for validating user input
const validateUserInput = (req, res, next) => {
    const { first_name, last_name, email, phone_number, password } = req.body;

    if (!first_name || !last_name) {
        return res.status(400).json({ message: "First name and last name are required" });
    }

    if (!email || !validator.isEmail(email)) {
        return res.status(400).json({ message: "Invalid email format" });
    }

    // if (!phone_number || !validator.isMobilePhone(phone_number, "any", { strictMode: true })) {
    //     return res.status(400).json({ message: "Invalid phone number format. Include country code." });
    // }

    if (!password || password.length < 6) {
        return res.status(400).json({ message: "Password must be at least 6 characters long" });
    }

    next(); // Proceed to the next middleware/controller
};

module.exports = validateUserInput;
