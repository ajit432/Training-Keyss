const validateRegistration = (req, res, next) => {
    const { firstName, lastName, email, password, phoneNumber } = req.body;

    if (!email || !phoneNumber) {
        return res.status(400).json({ message: 'Email and phone number are required' });
    }
    if (!firstName || !lastName) {
        return res.status(400).json({ message: 'firstName and lastName are required' });
    }
    if (!/^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(email)) {
        return res.status(400).json({ message: 'Invalid email format' });
    }
    if (!/^\+\d{1,3}\d{7,}$/g.test(phoneNumber)) {
        return res.status(400).json({ message: 'Phone number must include country code' });
    }
    
    next();
};

module.exports = validateRegistration;
