import admin from 'firebase-admin';
import 'dotenv/config'; // Backup safety initialization

console.log("Checking Env Loading...");
console.log("-> FIREBASE_PROJECT_ID is:", process.env.FIREBASE_PROJECT_ID);

const serviceAccount = {
  project_id: process.env.FIREBASE_PROJECT_ID,
  client_email: process.env.FIREBASE_CLIENT_EMAIL,
  private_key: process.env.FIREBASE_PRIVATE_KEY?.replace(/\\n/g, '\n'),
};

if (!serviceAccount.project_id) {
  throw new Error("⛔ CRITICAL ERROR: Node.js cannot read your .env file. Verify dotenv is loaded or file name is exactly '.env'.");
}

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount)
});

export default admin;
