import { Router } from 'express';
import { verifyToken } from '../middlewares/authMiddleware.js';
import User from '../models/User.js';

const router = Router();

router.post('/sync', verifyToken, async (req, res) => {
  const { email, username } = req.body;
  const user = await User.findOneAndUpdate(
    { firebaseUid: req.user.uid },
    { firebaseUid: req.user.uid, email, username },
    { upsert: true, new: true }
  );
  res.json(user);
});

router.put('/ai-preferences', verifyToken, async (req, res) => {
  const user = await User.findOneAndUpdate(
    { firebaseUid: req.user.uid },
    { aiPreferences: req.body },
    { new: true, upsert: true }
  );
  res.json(user);
});

export default router;