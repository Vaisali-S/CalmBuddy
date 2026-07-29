import mongoose from 'mongoose';

const recommendationSchema = new mongoose.Schema(
  {
    firebaseUid: { type: String, required: true, index: true },
    forDate: { type: String, required: true }, // 'YYYY-MM-DD', one per user per day
    dominantEmotion: String,
    personalNote: String, // one AI-generated line, cached
    activities: [{ type: { type: String }, title: String, description: String }],
  },
  { timestamps: true }
);
recommendationSchema.index({ firebaseUid: 1, forDate: 1 }, { unique: true });

export default mongoose.model('Recommendation', recommendationSchema);