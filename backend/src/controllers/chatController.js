import Conversation from '../models/Conversation.js';
import User from '../models/User.js';
import ComfortMessage from '../models/ComfortMessage.js';
import { getChatCompletion } from '../services/openaiService.js';
import { shouldTriggerComfort, generateComfortMessage } from '../services/comfortService.js';

export const sendMessage = async (req, res) => {
  try {
    const { conversationId, message } = req.body;
    if (!message?.trim()) return res.status(400).json({ error: 'Message required' });

    const user = await User.findOne({ firebaseUid: req.user.uid });
    const prefs = user?.aiPreferences || {};
    const companionStyle = prefs.companionStyle || 'Supportive';

    let convo = conversationId
      ? await Conversation.findOne({ _id: conversationId, firebaseUid: req.user.uid })
      : null;
    if (!convo) convo = new Conversation({ firebaseUid: req.user.uid, title: message.slice(0, 40) });

    convo.messages.push({ role: 'user', content: message });
    const history = convo.messages.slice(-10).map((m) => ({ role: m.role, content: m.content }));

    const { reply, emotion, intensity } = await getChatCompletion({ messages: history, companionStyle });

    // tag the just-added user message with detected emotion
    convo.messages[convo.messages.length - 1].emotion = emotion;
    convo.messages.push({ role: 'assistant', content: reply });
    await convo.save();

    let comfortMessage = null;
    if (shouldTriggerComfort({ emotion, intensity })) {
      const text = await generateComfortMessage({
        persona: prefs.comfortVoice || 'Self',
        customName: prefs.comfortVoiceCustomName,
        emotion,
        userMessage: message,
      });
      const saved = await ComfortMessage.create({
        firebaseUid: req.user.uid,
        message: text,
        persona: prefs.comfortVoice || 'Self',
        emotion,
      });
      comfortMessage = { id: saved._id, message: text, persona: saved.persona };
    }

    res.json({ conversationId: convo._id, reply, emotion, intensity, comfortMessage });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Chat service failed' });
  }
};

// replace existing getConversations
export const getConversations = async (req, res) => {
  const { search } = req.query;
  const filter = { firebaseUid: req.user.uid };
  if (search?.trim()) {
    filter.$or = [
      { title: { $regex: search, $options: 'i' } },
      { 'messages.content': { $regex: search, $options: 'i' } },
    ];
  }

  const convos = await Conversation.find(filter).sort({ updatedAt: -1 });

  const result = convos.map((c) => {
    const userEmotions = c.messages.filter((m) => m.role === 'user' && m.emotion).map((m) => m.emotion);
    const counts = {};
    userEmotions.forEach((e) => (counts[e] = (counts[e] || 0) + 1));
    const dominantEmotion = Object.entries(counts).sort((a, b) => b[1] - a[1])[0]?.[0] || 'neutral';
    const lastMessage = c.messages[c.messages.length - 1];

    return {
      id: c._id,
      title: c.title,
      preview: lastMessage?.content?.slice(0, 100) || '',
      dominantEmotion,
      messageCount: c.messages.length,
      updatedAt: c.updatedAt,
    };
  });

  res.json(result);
};

export const getConversation = async (req, res) => {
  const convo = await Conversation.findOne({ _id: req.params.id, firebaseUid: req.user.uid });
  if (!convo) return res.status(404).json({ error: 'Not found' });
  res.json(convo);
};