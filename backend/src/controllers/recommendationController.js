import Conversation from '../models/Conversation.js';
import Recommendation from '../models/Recommendation.js';
import { pickActivities } from '../data/activityLibrary.js';
import { generatePersonalNote } from '../services/recommendationService.js';

export const getTodayRecommendations = async (req, res) => {
  try {
    const today = new Date().toISOString().slice(0, 10);

    let existing = await Recommendation.findOne({ firebaseUid: req.user.uid, forDate: today });
    if (existing) return res.json(existing);

    // Determine dominant emotion from last 3 days of user messages
    const since = new Date(Date.now() - 3 * 24 * 60 * 60 * 1000);
    const convos = await Conversation.find({
      firebaseUid: req.user.uid,
      updatedAt: { $gte: since },
    }).select('messages');

    const counts = {};
    convos.forEach((c) =>
      c.messages
        .filter((m) => m.role === 'user' && m.emotion)
        .forEach((m) => (counts[m.emotion] = (counts[m.emotion] || 0) + 1))
    );
    const dominantEmotion = Object.entries(counts).sort((a, b) => b[1] - a[1])[0]?.[0] || 'neutral';

    const activities = pickActivities(dominantEmotion);
    const personalNote = await generatePersonalNote(dominantEmotion).catch(() => null);

    existing = await Recommendation.create({
      firebaseUid: req.user.uid,
      forDate: today,
      dominantEmotion,
      personalNote,
      activities,
    });

    res.json(existing);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to generate recommendations' });
  }
};