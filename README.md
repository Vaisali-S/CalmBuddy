# CalmBuddy

AI companion for continuous emotional well-being — built for early-career professionals.

## Tech Stack
- Frontend: Flutter, Dart, Riverpod, Hive, fl_chart
- Backend: Node.js, Express, MongoDB Atlas, Firebase Auth, OpenAI API

## Structure
- `mobile/` — Flutter app
- `backend/` — Node.js API
- `docs/` — Figma references, architecture notes
- `assets/` — shared design assets

## Setup
See Milestone 0 setup notes in project docs for Firebase, MongoDB, and OpenAI configuration.

## Development Order
1. Auth (Firebase) 
2. AI Chatbot (OpenAI) 
3. Emotion Detection 
4. Mood Timeline 
5. Journal 
6. Dashboard 
7. Activity Suggestions 
8. Blessings Jar

## Running Locally
Backend: `cd backend && npm install && npm run dev`
Mobile: `cd mobile && flutter pub get && flutter run`
