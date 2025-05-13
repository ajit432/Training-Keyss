const bcrypt = require("bcryptjs");

// Function to hash a password before storing
const hashPassword = async (password) => {
    const salt = await bcrypt.genSalt(10);
    return await bcrypt.hash(password, salt);
};

module.exports = hashPassword;
