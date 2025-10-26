// Decode Token (for Testing)


const jwt = require('jsonwebtoken');
require('dotenv').config();

const token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NSwiZW1haWwiOiJKb2huMUBnbWFpbC5jb20iLCJuYW1lIjoiSm9obiIsImlhdCI6MTc0MzQxNDE1MiwiZXhwIjoxNzQzNDE3NzUyfQ.m12ZtAaHWIeNfaCK02RzO92JOA7tvtZczW-Nc-qslJA"; // Replace with an actual token
try {
    const decoded = jwt.verify(token, process.env.JWT_SECRET);
    console.log(decoded);
} catch (error) {
    console.log("Invalid token", error.message);
}
