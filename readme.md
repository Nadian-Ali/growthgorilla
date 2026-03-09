# GrowthGorilla

Local-first full-stack workspace for frontend product discovery and mock-driven iteration.

---

## 🎯 For Product Managers

**New to this repo?** Start here: **[PM_QUICKSTART.md](PM_QUICKSTART.md)**

Quick links:
- **Getting Started**: [PM_QUICKSTART.md](PM_QUICKSTART.md) - 5-minute setup guide
- **Handoff Checklist**: [HANDOFF_CHECKLIST.md](HANDOFF_CHECKLIST.md) - Pre-zip verification
- **How to Package**: [HOW_TO_ZIP.md](HOW_TO_ZIP.md) - Create clean ZIP for client
- **Coding Agent Rules**: [CLAUDE.md](CLAUDE.md) - Share this with your AI assistant
- **Contributing Guide**: [CONTRIBUTING.md](CONTRIBUTING.md) - Architecture & workflow

**Workflow Summary:**
1. Build features with coding agent using mock data
2. Demo to client in browser (no backend needed)
3. Document backend requirements in feature READMEs
4. Hand off to developers when client approves

---

## Stack
- Backend: FastAPI
- Frontend: React + Vite
- Database target: PostgreSQL (RDS in future environments)
- Hosting target: AWS App Runner + RDS PostgreSQL

## Current Scope
- Local development only
- Environment scaffolding prepared for `development`, `staging`, and `production`
- Frontend feature architecture scaffolded for PM and coding-agent workflows

## Project Structure
```text
GrowthGorilla/
├── backend/
│   ├── __init__.py
│   ├── main.py
│   ├── requirements.txt
│   ├── .env.example
│   ├── .env.development
│   ├── .env.staging
│   └── .env.production
├── frontend/
│   ├── index.html
│   ├── package.json
│   ├── vite.config.js
│   ├── .env.example
│   ├── .env.development
│   ├── .env.staging
│   ├── .env.production
│   └── src/
│       ├── App.jsx
│       ├── main.jsx
│       ├── index.css
│       ├── components/
│       ├── styles/
│       ├── hooks/
│       ├── data/
│       └── features/
│           ├── auth/
│           ├── billing/
│           └── llms/
├── docs/
│   ├── PM_HANDOFF.md
│   ├── ENVIRONMENTS.md
│   └── FRONTEND_AGENT_WORKFLOW.md
├── Dockerfile
├── dockerfile
├── deploy.bat
├── CLAUDE.md
└── readme.md
```

## Local Setup

### Prerequisites
- Node.js 18+
- Python 3.11+

### Frontend
```bash
cd frontend
npm install
npm run dev
```
Frontend runs on `http://localhost:3000`.

### Backend
```bash
cd ..
pip install -r backend/requirements.txt
uvicorn backend.main:app --host 0.0.0.0 --port 8000 --reload
```
Backend health endpoint: `http://localhost:8000/health`.

## Environment Files
- Copy `.env.example` values when setting up a new environment.
- Keep real secrets out of git.
- See `docs/ENVIRONMENTS.md` for variable matrix and usage intent.

## Frontend Agent Rules
- Feature work must follow `CLAUDE.md` rules.
- Create and update feature code under `frontend/src/features/<feature>/` only.
- Keep feature README files updated whenever components/hooks/data/types change.

## API Endpoints (Current)
- `GET /health`

## Deployment Notes
- Docker and AWS App Runner scripts are included for later deployment stages.
- Infra build-out is intentionally out of scope for this handoff.