import { Router } from 'express';
import { verifyToken } from '../middlewares/authMiddleware.js';
import { sendMessage, getConversations, getConversation } from '../controllers/chatController.js';

const router = Router();

router.post('/message', verifyToken, sendMessage);
router.get('/conversations', verifyToken, getConversations);
router.get('/conversations/:id', verifyToken, getConversation);

export default router;