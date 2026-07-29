import { Router } from 'express';
import { verifyToken } from '../middlewares/authMiddleware.js';
import { addBlessing, getBlessings, deleteBlessing } from '../controllers/blessingController.js';

const router = Router();
router.post('/', verifyToken, addBlessing);
router.get('/', verifyToken, getBlessings);
router.delete('/:id', verifyToken, deleteBlessing);

export default router;