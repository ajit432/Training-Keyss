const express = require("express");
const { admin } = require("./firebase");
const { addUser } = require("./userService");

const app = express();
const PORT = 3000;

app.get("/", (req, res) => {
  res.send("Hello, Firebase with Node.js!");
});

app.get("/addUser", async (req, res) => {
  await addUser();
  res.send("User added to Firebase!");
});

app.listen(PORT, () => console.log(`Server running on port ${PORT}`));
