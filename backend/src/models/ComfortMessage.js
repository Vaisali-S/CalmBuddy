import mongoose from 'mongoose';

const comfortMessageSchema = new mongoose.Schema(
  {
    firebaseUid: { type: String, required: true, index: true },
    message: { type: String, required: true },
    persona: { type: String, required: true },
    emotion: { type: String, required: true },
    read: { type: Boolean, default: false },
  },
  { timestamps: true }
);

export default mongoose.model('ComfortMessage', comfortMessageSchema);