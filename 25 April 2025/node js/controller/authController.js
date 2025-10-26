const db = require('../config/db');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');

// ===================== Register ==================================
exports.register = (req, res) => {
  const { full_name, email, password } = req.body;
  const hash = bcrypt.hashSync(password, 8);

  db.query('INSERT INTO users (full_name, email, password) VALUES (?, ?, ?)',
    [full_name, email, hash],
    (err, result) => {
      if (err) return res.status(500).send(err);
      res.send({ message: 'User registered successfully' });
    });
};

// ================================= Login ======================================
exports.login = (req, res) => {
  const { email, password } = req.body;

  db.query('SELECT * FROM users WHERE email = ?', [email], (err, results) => {
    if (err || results.length === 0) return res.status(401).send('Invalid Email');
    console.log(results);
    
    const user = results[0];
    console.log("--------------------------------------");
    console.log(user);
    const isPasswordValid = bcrypt.compareSync(password, user.password);
    if (!isPasswordValid) return res.status(401).send('Invalid Password');

    const token = jwt.sign({ id: user.id }, process.env.JWT_SECRET, { expiresIn: '1d' });

    db.query('UPDATE users SET last_login = NOW() WHERE id = ?', [user.id]);
    res.send({ token });
  });
};

// ====================================== Profile ==================================
exports.profile = (req, res) => {
  const userId = req.user.id;
  db.query('SELECT id, full_name, email FROM users WHERE id = ?', [userId], (err, results) => {
    if (err) return res.status(500).send(err);
    res.send(results[0]);
  });
};
