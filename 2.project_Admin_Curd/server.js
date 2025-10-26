const express = require("express");
const dotenv = require("dotenv");
const bodyParser = require("body-parser");
const cors = require("cors");

const authRoutes = require("./routes/authRoutes");
const gadgetRoutes = require("./routes/gadgetRoutes");
const adminRoutes = require("./routes/adminRoutes");
const db = require("./config/db");

dotenv.config();

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(cors());
app.use(bodyParser.json());

// Routes
app.use("/api/auth", authRoutes);
app.use("/api/gadgets", gadgetRoutes);
app.use("/api/admin", adminRoutes); // New admin routes

app.listen(PORT, () => {
    console.log(`Server is running on port ${PORT}`);
});
