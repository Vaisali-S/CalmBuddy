import { Router } from 'express';
import { verifyToken } from '../middlewares/authMiddleware.js';
import { getTodayRecommendations } from '../controllers/recommendationController.js';

const router = Router();
router.get('/today', verifyToken, getTodayRecommendations);

export default router;