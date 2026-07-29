import { Router } from 'express';
import { verifyToken } from '../middlewares/authMiddleware.js';
import { createEntry, getEntries, getEntry, updateEntry, deleteEntry } from '../controllers/journalController.js';

const router = Router();
router.post('/', verifyToken, createEntry);
router.get('/', verifyToken, getEntries);
router.get('/:id', verifyToken, getEntry);
router.put('/:id', verifyToken, updateEntry);
router.delete('/:id', verifyToken, deleteEntry);

export default router;