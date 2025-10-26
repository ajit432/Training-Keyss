const { db } = require("./firebase");

async function addUser() {
  await db.collection("users").add({
    name: "John Doe",
    email: "john@example.com",
    age: 25
  });
  console.log("User added successfully!");
}

// ✅ Export the function properly
module.exports = { addUser };
