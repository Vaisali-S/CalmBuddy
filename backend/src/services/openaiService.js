const OPENAI_URL = 'https://api.openai.com/v1/chat/completions';

const STYLE_PROMPTS = {
  Motivational: 'energetic, encouraging, pushes the user gently toward action',
  Supportive: 'warm, validating, listens first before offering perspective',
  Friendly: 'casual, light-hearted, talks like a close friend',
};

export function buildSystemPrompt({ companionStyle = 'Supportive' } = {}) {
  return `You are CalmBuddy, an emotional wellbeing companion for early-career professionals. 
You are NOT a therapist and must not diagnose or give medical advice — if the user describes crisis-level distress, gently suggest professional help or a helpline.
Tone: ${STYLE_PROMPTS[companionStyle] || STYLE_PROMPTS.Supportive}.
Keep replies concise (2-5 sentences), conversational, and emotionally attuned. Never lecture.`;
}

export async function getChatCompletion({ messages, companionStyle }) {
  const systemPrompt = buildSystemPrompt({ companionStyle });

  const res = await fetch(OPENAI_URL, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      Authorization: `Bearer ${process.env.OPENAI_API_KEY}`,
    },
    body: JSON.stringify({
      model: process.env.OPENAI_MODEL || 'gpt-4o-mini',
      messages: [{ role: 'system', content: systemPrompt }, ...messages],
      max_tokens: 300,
      temperature: 0.8,
    }),
  });

  if (!res.ok) {
    const err = await res.text();
    throw new Error(`OpenAI error: ${err}`);
  }

  const data = await res.json();
  return data.choices[0].message.content.trim();
}