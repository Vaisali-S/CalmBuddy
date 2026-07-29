const OPENAI_URL = 'https://api.openai.com/v1/chat/completions';
const EMOTIONS = [
  'joy', 'pride', 'gratitude', 'calm',
  'sadness', 'disappointment', 'loneliness', 'overwhelm', 'anger', 'anxiety', 'neutral',
];

export async function classifyJournalEmotion(text) {
  const res = await fetch(OPENAI_URL, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      Authorization: `Bearer ${process.env.OPENAI_API_KEY}`,
    },
    body: JSON.stringify({
      model: process.env.OPENAI_MODEL || 'gpt-4o-mini',
      messages: [
        {
          role: 'user',
          content: `Classify the dominant emotion in this journal entry. Reply with ONLY one word from: ${EMOTIONS.join(', ')}.\n\nEntry: "${text}"`,
        },
      ],
      max_tokens: 5,
      temperature: 0,
    }),
  });
  if (!res.ok) return 'neutral';
  const data = await res.json();
  const word = data.choices[0].message.content.trim().toLowerCase();
  return EMOTIONS.includes(word) ? word : 'neutral';
}