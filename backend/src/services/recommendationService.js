const OPENAI_URL = 'https://api.openai.com/v1/chat/completions';

export async function generatePersonalNote(dominantEmotion) {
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
          content: `In one short warm sentence (max 18 words), introduce today's wellbeing suggestions to someone who's been mostly feeling "${dominantEmotion}" lately. No greeting, just the sentence.`,
        },
      ],
      max_tokens: 40,
      temperature: 0.8,
    }),
  });
  if (!res.ok) return null;
  const data = await res.json();
  return data.choices[0].message.content.trim();
}