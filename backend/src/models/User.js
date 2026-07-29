import mongoose from 'mongoose';

const userSchema = new mongoose.Schema(
  {
    firebaseUid: { type: String, required: true, unique: true },
    email: String,
    username: String,
    aiPreferences: {
      companionStyle: { type: String, default: 'Supportive' },
      voice: { type: String, default: 'Ara' },
      reminderTimes: [String],
      memoryEnabled: { type: Boolean, default: true },
      notificationsEnabled: { type: Boolean, default: true },
      comfortVoice: { type: String, default: 'Self' },
      comfortVoiceCustomName: String,
    },
  },
  { timestamps: true }
);

export default mongoose.model('User', userSchema);