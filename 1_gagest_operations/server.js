const express = require('express');
const bodyParser = require('body-parser');
const dotenv = require('dotenv');
const gadgetRoutes = require('./routes/gadgetRoutes');

dotenv.config();

const app = express();
app.use(bodyParser.json());

// API Routes
app.use('/api/gagest_operation', gadgetRoutes);

// Server Start
const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
    console.log(`Server running on port ${PORT}`);
});
