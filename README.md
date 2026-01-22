# OpenHumanizer - React Conversion (Full Stack)

This ZIP contains a **full conversion** of your PHP project into:

- **client/**: React (Vite) front-end
- **server/**: Node/Express API + MySQL
- **opennzti_ai_humanizer.sql**: your database dump (import this)

## Quick start (local)

### 1) Database
Create a database and import:
- `opennzti_ai_humanizer.sql`

### 2) Server
```bash
cd server
cp .env.example .env
# edit .env (DB_* + JWT_SECRET)
npm install
npm run dev
```

### 3) Client
```bash
cd client
cp .env.example .env
npm install
npm run dev
```

Open:
- Client: http://localhost:5173
- API:    http://localhost:8080/health

## Notes about the conversion
- All UI pages are now React routes/components.
- Core tool logic runs via API endpoints.
- Humanizer + grammar tools are **offline / no external keys needed**.
- Admin login uses the existing `admin_settings` values from your DB and returns a JWT token.

If you want to re-add DeepSeek/Gemini/OpenAI calls later, you can extend `server/src/routes.js` safely using env vars.
