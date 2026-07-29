import BlessingEntry from '../models/BlessingEntry.js';

const MILESTONES = [10, 50, 100, 250];

export const addBlessing = async (req, res) => {
  const { content } = req.body;
  if (!content?.trim()) return res.status(400).json({ error: 'Content required' });

  const entry = await BlessingEntry.create({ firebaseUid: req.user.uid, content: content.trim() });
  const count = await BlessingEntry.countDocuments({ firebaseUid: req.user.uid });
  const newMilestone = MILESTONES.includes(count) ? count : null;

  res.status(201).json({ entry, count, newMilestone });
};

export const getBlessings = async (req, res) => {
  const entries = await BlessingEntry.find({ firebaseUid: req.user.uid }).sort({ createdAt: -1 });
  const count = entries.length;
  const nextMilestone = MILESTONES.find((m) => m > count) || null;
  res.json({ entries, count, nextMilestone, milestones: MILESTONES });
};

export const deleteBlessing = async (req, res) => {
  await BlessingEntry.deleteOne({ _id: req.params.id, firebaseUid: req.user.uid });
  res.status(204).send();
};