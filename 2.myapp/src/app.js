// const express = require('express')
// const mongoose = require('mongoose')
// const path = require('./routes/userRoutes');
// const mymiddleware = require('./middleware/authMiddleware');

// const app = express()
// // app.use(express.json())
// app.use(express.json());
// console.log(typeof mymiddleware); 
// app.use(mymiddleware);


// mongoose.connect("mongodb://localhost:27017",{
//     useNewUrlParser: true,
//   useUnifiedTopology: true
// }).then(()=>console.log("DB Connected"))
//   .catch(err =>console.log(err));

// app.use("/api/user",path);

// app.listen(5500,()=>{ console.log("Server running on port 5500");
// })

const express = require('express');
const mongoose = require('mongoose');
const xyz = require('./routes/userRoutes');  // Import user routes
const mymiddleware = require('./middleware/authMiddleware'); // Import middleware

const app = express();

// Middleware
app.use(express.json());
console.log(typeof mymiddleware);  // Debug: Should print "function"
console.log(typeof userRoutes);  // Debug: Should print "function"

// app.use(mymiddleware); // Apply authentication middleware

// MongoDB Connection
mongoose.connect("mongodb://localhost:27017", {
    useNewUrlParser: true,
    useUnifiedTopology: true
}).then(() => console.log("DB Connected"))
  .catch(err => console.log(err));

// Routes
app.use("/api/user", xyz);

// Start Server
app.listen(5500, () => {
    console.log("Server running on port 5500");
});
