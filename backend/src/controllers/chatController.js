import Conversation from '../models/Conversation.js';
import User from '../models/User.js';
import { getChatCompletion } from '../services/openaiService.js';

export const sendMessage = async (req, res) => {
  try {
    const { conversationId, message } = req.body;
    if (!message?.trim()) return res.status(400).json({ error: 'Message required' });

    const user = await User.findOne({ firebaseUid: req.user.uid });
    const companionStyle = user?.aiPreferences?.companionStyle || 'Supportive';

    let convo = conversationId
      ? await Conversation.findOne({ _id: conversationId, firebaseUid: req.user.uid })
      : null;

    if (!convo) {
      convo = new Conversation({ firebaseUid: req.user.uid, title: message.slice(0, 40) });
    }

    convo.messages.push({ role: 'user', content: message });

    const history = convo.messages.slice(-10).map((m) => ({ role: m.role, content: m.content }));
    const reply = await getChatCompletion({ messages: history, companionStyle });

    convo.messages.push({ role: 'assistant', content: reply });
    await convo.save();

    res.json({ conversationId: convo._id, reply });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Chat service failed' });
  }
};

export const getConversations = async (req, res) => {
  const convos = await Conversation.find({ firebaseUid: req.user.uid })
    .select('title updatedAt messages')
    .sort({ updatedAt: -1 });
  res.json(convos);
};

export const getConversation = async (req, res) => {
  const convo = await Conversation.findOne({ _id: req.params.id, firebaseUid: req.user.uid });
  if (!convo) return res.status(404).json({ error: 'Not found' });
  res.json(convo);
};