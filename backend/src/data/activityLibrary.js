// Rule-based library — categorized by the emotion they best address
export const ACTIVITY_LIBRARY = {
  sadness: [
    { type: 'music', title: 'Comfort playlist', description: 'Songs that sit with you, not against you.' },
    { type: 'journal', title: '3-line release', description: 'Write three sentences about what\'s heavy today.' },
  ],
  loneliness: [
    { type: 'connect', title: 'Reach out to one person', description: 'A short message to someone who cares counts.' },
    { type: 'breathing', title: '4-7-8 breathing', description: '4 counts in, 7 hold, 8 out. Repeat 4 times.' },
  ],
  overwhelm: [
    { type: 'breathing', title: 'Box breathing', description: '4 counts in, 4 hold, 4 out, 4 hold. Resets your nervous system.' },
    { type: 'task', title: 'Brain dump', description: 'List everything on your mind — no order needed.' },
  ],
  anxiety: [
    { type: 'grounding', title: '5-4-3-2-1 grounding', description: 'Name 5 things you see, 4 you feel, 3 you hear, 2 you smell, 1 you taste.' },
    { type: 'walk', title: '10-minute walk', description: 'Movement outside lowers cortisol fast.' },
  ],
  anger: [
    { type: 'movement', title: 'Shake it out', description: '60 seconds of physical release — jumping, stretching, anything.' },
    { type: 'journal', title: 'Unsent letter', description: 'Write what you\'d say, then don\'t send it.' },
  ],
  disappointment: [
    { type: 'reframe', title: 'One thing you tried', description: 'Name one thing you did well today, regardless of outcome.' },
    { type: 'gratitude', title: 'Add to Blessings Jar', description: 'Even small wins deserve a place there.' },
  ],
  joy: [
    { type: 'gratitude', title: 'Bottle this moment', description: 'Add today\'s win to your Blessings Jar before it fades.' },
    { type: 'share', title: 'Tell someone', description: 'Good news doubles when shared.' },
  ],
  calm: [
    { type: 'reflect', title: 'Quiet journaling', description: 'Capture what\'s working right now — it\'s worth remembering.' },
  ],
  neutral: [
    { type: 'checkin', title: 'Quick mood check-in', description: 'A 30-second chat with CalmBuddy to name how you\'re really doing.' },
  ],
};

export function pickActivities(dominantEmotion, count = 2) {
  const pool = ACTIVITY_LIBRARY[dominantEmotion] || ACTIVITY_LIBRARY.neutral;
  return pool.slice(0, count);
}