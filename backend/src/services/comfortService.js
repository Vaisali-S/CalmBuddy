const OPENAI_URL = 'https://api.openai.com/v1/chat/completions';

// Emotions where the user likely wants to be personally reassured, not coached
const COMFORT_TRIGGER_EMOTIONS = ['sadness', 'disappointment', 'loneliness', 'overwhelm'];
const MIN_INTENSITY = 4;

export function shouldTriggerComfort({ emotion, intensity }) {
  return COMFORT_TRIGGER_EMOTIONS.includes(emotion) && intensity >= MIN_INTENSITY;
}

export async function generateComfortMessage({ persona, customName, emotion, userMessage }) {
  const who = persona === 'Custom' ? (customName || 'someone who loves them') : persona === 'Self' ? 'their own inner voice, gentle and reassuring' : `their ${persona.toLowerCase()}`;

  const prompt = `Write exactly 2 short sentences of comfort, as if spoken by ${who}, to someone feeling ${emotion} after saying: "${userMessage}".
Be warm, specific to what they said, and never generic or clichéd. No greeting, no sign-off. Just the words.`;

  const res = await fetch(OPENAI_URL, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      Authorization: `Bearer ${process.env.OPENAI_API_KEY}`,
    },
    body: JSON.stringify({
      model: process.env.OPENAI_MODEL || 'gpt-4o-mini',
      messages: [{ role: 'user', content: prompt }],
      max_tokens: 100,
      temperature: 0.9,
    }),
  });

  if (!res.ok) throw new Error(`OpenAI error: ${await res.text()}`);
  const data = await res.json();
  return data.choices[0].message.content.trim();
}