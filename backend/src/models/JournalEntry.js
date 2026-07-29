import mongoose from 'mongoose';

const journalEntrySchema = new mongoose.Schema(
  {
    firebaseUid: { type: String, required: true, index: true },
    title: { type: String, default: '' },
    content: { type: String, required: true },
    emotion: { type: String, default: 'neutral' },
    entryDate: { type: Date, default: Date.now }, // date the entry represents (user can backdate)
  },
  { timestamps: true }
);

export default mongoose.model('JournalEntry', journalEntrySchema);