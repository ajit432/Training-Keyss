const admin = require("firebase-admin");
const serviceAccount = require("./fir-node-conn-firebase-adminsdk-fbsvc-49ae829f85.json");

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount),
  databaseURL: "https://firestore.googleapis.com/v1/projects/fir-node-conn/databases/(default)" //Firebase Database URL
});

const db = admin.firestore(); // For Firestore Database

module.exports = { admin, db };
