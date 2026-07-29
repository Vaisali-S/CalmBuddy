const OPENAI_URL = 'https://api.openai.com/v1/chat/completions';

const STYLE_PROMPTS = {
  Motivational: 'energetic, encouraging, pushes the user gently toward action',
  Supportive: 'warm, validating, listens first before offering perspective',
  Friendly: 'casual, light-hearted, talks like a close friend',
};

const EMOTIONS = [
  'joy', 'pride', 'gratitude', 'calm',
  'sadness', 'disappointment', 'loneliness', 'overwhelm', 'anger', 'anxiety', 'neutral',
];

export function buildSystemPrompt({ companionStyle = 'Supportive' } = {}) {
  return `You are CalmBuddy, an emotional wellbeing companion for early-career professionals.
You are NOT a therapist and must not diagnose or give medical advice — if the user describes crisis-level distress, gently suggest professional help or a helpline.
Tone: ${STYLE_PROMPTS[companionStyle] || STYLE_PROMPTS.Supportive}.
Keep replies concise (2-5 sentences), conversational, emotionally attuned, never lecture.

Respond ONLY with valid JSON, no markdown, matching exactly:
{
  "reply": "your conversational reply",
  "emotion": "one of: ${EMOTIONS.join(', ')}",
  "intensity": 1-5 (how strongly the user's LAST message expressed that emotion)
}`;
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
      response_format: { type: 'json_object' },
    }),
  });

  if (!res.ok) throw new Error(`OpenAI error: ${await res.text()}`);

  const data = await res.json();
  const parsed = JSON.parse(data.choices[0].message.content);
  return {
    reply: parsed.reply?.trim() || "I'm here with you.",
    emotion: EMOTIONS.includes(parsed.emotion) ? parsed.emotion : 'neutral',
    intensity: Math.min(5, Math.max(1, Number(parsed.intensity) || 1)),
  };
}