// Maps detected emotions to a -2..+2 valence score for charting
export const EMOTION_SCORE = {
  joy: 2, pride: 2, gratitude: 2,
  calm: 1,
  neutral: 0,
  disappointment: -1, loneliness: -1, anxiety: -1,
  sadness: -2, overwhelm: -2, anger: -2,
};

export function scoreOf(emotion) {
  return EMOTION_SCORE[emotion] ?? 0;
}