import 'dotenv/config'; // Must be line #1
import express from 'express';
import cors from 'cors';
import helmet from 'helmet';
import morgan from 'morgan';
import userRoutes from './routes/userRoutes.js';
import chatRoutes from './routes/chatRoutes.js';
import comfortRoutes from './routes/comfortRoutes.js';
import moodRoutes from './routes/moodRoutes.js';
import journalRoutes from './routes/journalRoutes.js';
import recommendationRoutes from './routes/recommendationRoutes.js';
import blessingRoutes from './routes/blessingRoutes.js';

const app = express();
app.use(express.json());
app.use('/api/blessings', blessingRoutes);
app.use('/api/recommendations', recommendationRoutes);
app.use('/api/journal', journalRoutes);
app.use('/api/mood', moodRoutes);
app.use('/api/users', userRoutes);
app.use('/api/chat', chatRoutes);
app.use('/api/comfort', comfortRoutes);

app.use(helmet());
app.use(cors());
app.use(express.json());
app.use(morgan('dev'));

app.get('/health', (req, res) => {
  res.status(200).json({ status: 'ok', service: 'CalmBuddy API' });
});

export default app;