const express = require('express');
const app = express();
const gadgetRoutes = require('./routes/gadgetRoutes');

app.use(express.json()); // Middleware to parse JSON requests
app.use('/api', gadgetRoutes); // Mount gadget routes

const PORT = process.env.PORT || 5000;
app.listen(PORT, () => console.log(`Server running on port ${PORT}`));
