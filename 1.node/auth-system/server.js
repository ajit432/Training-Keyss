const express = require('express');
const bodyParser = require('body-parser');
const cors = require('cors');
const authRoutes = require('./routes/authRoutes');

const app = express();
app.use(cors());
app.use(bodyParser.json());

app.use('/api/auth', authRoutes);

const PORT = 3000; // Directly define the port
app.listen(PORT, () => {
    console.log(`Server is running on port ${PORT}`);
});
