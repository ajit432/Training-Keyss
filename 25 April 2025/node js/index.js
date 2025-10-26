require('dotenv').config();
const express = require('express');
const app = express();
const cors = require('cors');

app.use(cors());
app.use(express.json());

app.get('/', (req, res) => res.send('Welcome'));

app.use('/api/auth', require('./routes/authRoutes'));
app.use('/api/gadgets', require('./routes/gadgetRoutes'));

const PORT = process.env.PORT || 5000;
app.listen(PORT, () => console.log(`Server running on port  http://localhost:${PORT}`));
