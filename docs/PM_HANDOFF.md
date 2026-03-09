# PM Handoff

## Purpose
This workspace is prepared for frontend product discovery and mock-first sketching.

## What Is Ready
- Local FastAPI backend with health endpoint.
- React frontend with feature-domain routes: `auth`, `billing`, `llms`.
- Strict feature-based architecture scaffold under `frontend/src/features/`.
- Env file scaffolding for `development`, `staging`, and `production`.

## What Is Intentionally Out Of Scope
- Production infrastructure provisioning.
- Real database migrations and schema setup.
- Final API implementation for domain endpoints.

## How PM/Design Can Start
1. Run frontend locally (`npm run dev`) and iterate on feature pages.
2. Keep all domain UI work inside the relevant feature folder.
3. Use mock JSON files first; do not block on backend readiness.
4. Update each feature README when flows/components/data change.

## Handoff Guardrails
- Follow `CLAUDE.md` for all feature folder and documentation constraints.
- Use shared folders only for truly reusable cross-feature pieces.
