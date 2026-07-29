import mongoose from 'mongoose';

const blessingEntrySchema = new mongoose.Schema(
  {
    firebaseUid: { type: String, required: true, index: true },
    content: { type: String, required: true },
  },
  { timestamps: true }
);

export default mongoose.model('BlessingEntry', blessingEntrySchema);