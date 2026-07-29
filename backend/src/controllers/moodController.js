import Conversation from '../models/Conversation.js';
import { scoreOf } from '../services/moodService.js';

// Returns one entry per day: { date, avgScore, dominantEmotion, count }
export const getMoodTimeline = async (req, res) => {
  try {
    const { from, to } = req.query;
    const fromDate = from ? new Date(from) : new Date(Date.now() - 90 * 24 * 60 * 60 * 1000);
    const toDate = to ? new Date(to) : new Date();

    const convos = await Conversation.find({
      firebaseUid: req.user.uid,
      'messages.createdAt': { $gte: fromDate, $lte: toDate },
    }).select('messages');

    const byDay = {}; // 'YYYY-MM-DD' -> { emotions: [], scores: [] }

    for (const convo of convos) {
      for (const m of convo.messages) {
        if (m.role !== 'user' || !m.emotion) continue;
        if (m.createdAt < fromDate || m.createdAt > toDate) continue;
        const day = m.createdAt.toISOString().slice(0, 10);
        byDay[day] ??= { emotions: [], scores: [] };
        byDay[day].emotions.push(m.emotion);
        byDay[day].scores.push(scoreOf(m.emotion));
      }
    }

    const timeline = Object.entries(byDay)
      .map(([date, { emotions, scores }]) => {
        const counts = {};
        emotions.forEach((e) => (counts[e] = (counts[e] || 0) + 1));
        const dominantEmotion = Object.entries(counts).sort((a, b) => b[1] - a[1])[0][0];
        const avgScore = scores.reduce((a, b) => a + b, 0) / scores.length;
        return { date, avgScore: Number(avgScore.toFixed(2)), dominantEmotion, count: emotions.length };
      })
      .sort((a, b) => a.date.localeCompare(b.date));

    res.json(timeline);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to load mood timeline' });
  }
};