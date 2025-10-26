const db = require("../config/db");
const bcrypt = require("bcryptjs");
const jwt = require("jsonwebtoken");
//! ================================ Register ===================================== working fine 
exports.register = (req, res) => {
  const { first_name, last_name, email, password } = req.body; // pass in body 
  // check all fileds are required 
  if (!first_name || !last_name || !email || !password) {
    return res.status(400).json({ message: "All fields are required" });
  }
  // check valid mail or not
  if (!/\S+@\S+\.\S+/.test(email)) {
    return res.status(400).json({ message: "Invalid email" });
  }
  // check password length minimum 3 
  if (password.length < 3) {
    return res.status(400).json({ message: "Password must be at least 3 characters" });
  }
  // Check email is already exist or not  then save to data base 
  db.query("SELECT * FROM users WHERE email = ?", [email], (err, results) => {
    if (results.length > 0) {
      return res.status(400).json({ message: "Email already exists" });
    }
    // encrpyt the password 
    const hashedPassword = bcrypt.hashSync(password, 10);
    // save data into data base 
    db.query(
      "INSERT INTO users (first_name, last_name, email, password) VALUES (?, ?, ?, ?)",
      [first_name, last_name, email, hashedPassword],
      (err, result) => {
        if (err) throw err;
        res.status(201).json({ message: "User registered" });
      }
    );
  });
};


//! ================================ Login =====================================
exports.login = (req, res) => {
  const { email, password } = req.body; // pass by body

  db.query("SELECT * FROM users WHERE email = ?", [email], (err, results) => {
    if (results.length === 0) return res.status(401).json({ message: "Invalid email or password" });


    console.log(`The result is : ${results}-------------`); //? check what is the contain in result
    
    const user = results[0];
    // console.log(`The user or results[0] is : ${user}-------------------`); //? check what is the contain in user
    
    const isMatch = bcrypt.compareSync(password, user.password);

    if (!isMatch) return res.status(401).json({ message: "Invalid email or password" });

    const token = jwt.sign(
      {
        id: user.id,
        first_name: user.first_name,
        last_name: user.last_name,
        email: user.email,
      },
      process.env.JWT_SECRET,
      { expiresIn: "7d" }
    );

    res.status(200).json( { token, results , user, });
  });
};

//! ============================= profile =============================
exports.getProfile = (req, res) => {
    // req.user is set in the verifyToken middleware
    const { first_name, last_name, email } = req.user;
    res.status(200).json({ first_name, last_name, email });
  };