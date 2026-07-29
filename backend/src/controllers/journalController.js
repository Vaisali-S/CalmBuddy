import JournalEntry from '../models/JournalEntry.js';
import { classifyJournalEmotion } from '../services/journalEmotionService.js';

export const createEntry = async (req, res) => {
  try {
    const { title, content, entryDate } = req.body;
    if (!content?.trim()) return res.status(400).json({ error: 'Content required' });

    const emotion = await classifyJournalEmotion(content);
    const entry = await JournalEntry.create({
      firebaseUid: req.user.uid,
      title: title?.trim() || '',
      content: content.trim(),
      emotion,
      entryDate: entryDate ? new Date(entryDate) : new Date(),
    });
    res.status(201).json(entry);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to save journal entry' });
  }
};

export const getEntries = async (req, res) => {
  const entries = await JournalEntry.find({ firebaseUid: req.user.uid }).sort({ entryDate: -1 });
  res.json(entries);
};

export const getEntry = async (req, res) => {
  const entry = await JournalEntry.findOne({ _id: req.params.id, firebaseUid: req.user.uid });
  if (!entry) return res.status(404).json({ error: 'Not found' });
  res.json(entry);
};

export const updateEntry = async (req, res) => {
  const { title, content } = req.body;
  const update = { title, content };
  if (content?.trim()) update.emotion = await classifyJournalEmotion(content);
  const entry = await JournalEntry.findOneAndUpdate(
    { _id: req.params.id, firebaseUid: req.user.uid },
    update,
    { new: true }
  );
  if (!entry) return res.status(404).json({ error: 'Not found' });
  res.json(entry);
};

export const deleteEntry = async (req, res) => {
  await JournalEntry.deleteOne({ _id: req.params.id, firebaseUid: req.user.uid });
  res.status(204).send();
};