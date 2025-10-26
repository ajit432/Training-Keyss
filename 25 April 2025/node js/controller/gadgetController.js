const db = require('../config/db'); // Your MySQL connection

// Get all gadgets for the logged-in user =============================== 
//!  working Properlly
exports.getGadgets = (req, res) => {
  const userId = req.user.id; // Extract user ID from JWT token
  const query = "SELECT * FROM gadgets WHERE user_id = ?";
  
  db.query(query, [userId], (err, result) => {
    if (err) return res.status(500).send('Database error: ' + err);
    res.status(200).json({ gadgets: result });
  });
};


//!  working Properlly 
// Add a new gadget ==========================================================
exports.addGadget = (req, res) => {
  const { name, brand, description } = req.body;
  const userId = req.user.id;
  
  if (!name || !brand || !description) {
    return res.status(400).send('All fields are required');
  }

  db.query(
    'INSERT INTO gadgets (user_id, name, brand, description) VALUES (?, ?, ?, ?)',
    [userId, name, brand, description],
    (err) => {
      if (err) return res.status(500).send('Database error: ' + err);
      res.send({ message: 'Gadget added' });
    }
  );
};

// Update a gadget ===========================================================
//! Working Properlly
exports.updateGadget = (req, res) => {
  const gadgetId = req.params.id;
  const { name, brand, description } = req.body;

  if (!name || !brand || !description) {
    return res.status(400).send('All fields are required');
  }

  const query = "UPDATE gadgets SET name = ?, brand = ?, description = ? WHERE id = ?";
  
  db.query(query, [name, brand, description, gadgetId], (err, result) => {
    if (err) return res.status(500).send('Database error: ' + err);
    if (result.affectedRows === 0) return res.status(404).send('Gadget not found');
    res.status(200).send('Gadget updated');
  });
};





// Delete a specific gadget
//! Woking properlly 
exports.deleteGadget = (req, res) => {
  const gadgetId = req.params.id;
  const query = "DELETE FROM gadgets WHERE id = ?";

  db.query(query, [gadgetId], (err, result) => {
    if (err) return res.status(500).send('Database error: ' + err);
    if (result.affectedRows === 0) return res.status(404).send('Gadget not found');
    res.status(200).send('Gadget deleted');
  });
};




// Delete all gadgets for the user
exports.deleteAllGadgets = (req, res) => {
 
  
  const userId = req.user.id;
  
  console.log("User ID for delete-all:", userId); 
  const query = "DELETE FROM gadgets WHERE user_id = ?";

  db.query(query, [userId], (err, result) => {
    if (err) {
      console.log(err);
      return res.status(500).send('Database error: ' );
    }

    if (result.affectedRows === 0) {
      return res.status(404).send('No gadgets found for this user');
    }

    res.status(200).send('All gadgets deleted successfully');
  });
};

// exports.washim  = (req,res) => {
//   res.send("washimalam");
  
// };



// 8144998626 madan 
