import { Router } from 'express';
import { verifyToken } from '../middlewares/authMiddleware.js';
import { getMoodTimeline } from '../controllers/moodController.js';

const router = Router();
router.get('/timeline', verifyToken, getMoodTimeline);

export default router;