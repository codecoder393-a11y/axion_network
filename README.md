Axion Backend (Python)

This repository contains the Axion blockchain backend (Flask). The project was cleaned up for Render deployment — Vercel/serverless files and Node-related files were removed.

Quick notes
- Entry point: `main.py` (defines Flask `app`).
- Use Gunicorn to run the app: `gunicorn main:app --bind 0.0.0.0:$PORT`.
- A Dockerfile is included for container-based deployment.

Deploying on Render
1. Create a new Web Service on Render and select Docker (recommended) or use "Web Service" with a Python environment.
2. Connect the GitHub repo `codecoder393-a11y/axion_network`.
3. If using Docker, Render will build the provided `Dockerfile`. If using native Python, set the start command to:

```
gunicorn main:app --bind 0.0.0.0:$PORT
```

If you want help completing the Render setup (service creation, environment variables, health checks), ask and I will guide or run commands if you provide the Render service/API token.
This is a small local backend to host user avatars for the Axion app.

Endpoints added (do not remove any existing backend endpoints in your real backend):

- POST /api/upload-avatar
  - form-data: avatar (file), address (string)
  - returns JSON: { address, url }

- GET /api/avatar/:address
  - returns JSON: { address, url } or 404

- Static files served at /uploads/*

Run locally:

1) cd backend
2) npm install
3) npm start

This is optional — your main production backend can continue to operate. The app is written to try the production BACKEND_URL first; you can also run this local backend and point the app to it for local testing by changing `app/(tabs)/api.ts` BACKEND_URL.
