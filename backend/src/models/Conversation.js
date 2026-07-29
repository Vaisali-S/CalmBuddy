import mongoose from 'mongoose';

const messageSchema = new mongoose.Schema(
  {
    role: { type: String, enum: ['user', 'assistant'], required: true },
    content: { type: String, required: true },
    emotion: { type: String, default: null }, // filled in Milestone 3
  },
  { timestamps: true }
);

const conversationSchema = new mongoose.Schema(
  {
    firebaseUid: { type: String, required: true, index: true },
    title: { type: String, default: 'New Conversation' },
    messages: [messageSchema],
  },
  { timestamps: true }
);

export default mongoose.model('Conversation', conversationSchema);