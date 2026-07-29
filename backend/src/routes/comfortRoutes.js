import { Router } from 'express';
import { verifyToken } from '../middlewares/authMiddleware.js';
import ComfortMessage from '../models/ComfortMessage.js';

const router = Router();

router.get('/', verifyToken, async (req, res) => {
  const messages = await ComfortMessage.find({ firebaseUid: req.user.uid }).sort({ createdAt: -1 });
  res.json(messages);
});

router.patch('/:id/read', verifyToken, async (req, res) => {
  const updated = await ComfortMessage.findOneAndUpdate(
    { _id: req.params.id, firebaseUid: req.user.uid },
    { read: true },
    { new: true }
  );
  res.json(updated);
});

export default router;