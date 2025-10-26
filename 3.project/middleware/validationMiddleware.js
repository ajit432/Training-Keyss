const { body, validationResult } = require("express-validator");

exports.validateRegister = [
    body("firstName").notEmpty().withMessage("First Name is required"),
    body("lastName").notEmpty().withMessage("Last Name is required"),
    body("email")
        .isEmail()
        .withMessage("Invalid email address")
        .normalizeEmail(),
    body("password")
        .isLength({ min: 6 })
        .withMessage("Password must be at least 6 characters long"),
    body("phone")
        // .matches(/^\+\d{1,3}\d{10}$/)
        .matches(/^\+91\d{10}$/)
        .withMessage("Phone number must have country code and be valid"),
    (req, res, next) => {
        const errors = validationResult(req);
        if (!errors.isEmpty()) {
            return res.status(400).json({ errors: errors.array() });
        }
        next();
    },
];
