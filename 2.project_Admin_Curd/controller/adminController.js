const db = require("../config/db");

/**
 * @desc Get all users with their gadget count and last login date
 * @route GET /api/admin/users
 * @access Admin Only
 */
exports.getAllUsers = (req, res) => {
    const query = `
        SELECT users.id, users.name, users.email, users.last_login, 
        (SELECT COUNT(*) FROM gadgets WHERE gadgets.user_id = users.id) AS gadget_count
        FROM users
    `;

    db.query(query, (err, results) => {
        if (err) return res.status(500).json({ message: "Database error" });

        res.json({ users: results });
    });
};

/**
 * @desc Delete a specific user and all their gadgets
 * @route DELETE /api/admin/users/:id
 * @access Admin Only
 */
exports.deleteUser = (req, res) => {
    const userId = req.params.id;

    // First, delete gadgets associated with the user
    const deleteGadgetsQuery = "DELETE FROM gadgets WHERE user_id = ?";
    db.query(deleteGadgetsQuery, [userId], (err) => {
        if (err) return res.status(500).json({ message: "Error deleting gadgets" });

        // Now, delete the user
        const deleteUserQuery = "DELETE FROM users WHERE id = ?";
        db.query(deleteUserQuery, [userId], (err, result) => {
            if (err) return res.status(500).json({ message: "Error deleting user" });

            if (result.affectedRows === 0) {
                return res.status(404).json({ message: "User not found" });
            }

            res.json({ message: "User and their gadgets deleted successfully" });
        });
    });
};

/**
 * @desc Delete all users and all gadgets
 * @route DELETE /api/admin/users
 * @access Admin Only
 */
exports.deleteAllUsers = (req, res) => {
    // Delete all gadgets first
    const deleteAllGadgetsQuery = "DELETE FROM gadgets";
    db.query(deleteAllGadgetsQuery, (err) => {
        if (err) return res.status(500).json({ message: "Error deleting gadgets" });

        // Now delete all users
        const deleteAllUsersQuery = "DELETE FROM users";
        db.query(deleteAllUsersQuery, (err) => {
            if (err) return res.status(500).json({ message: "Error deleting users" });

            res.json({ message: "All users and their gadgets deleted successfully" });
        });
    });
};
