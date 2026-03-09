# Frontend Agent Workflow

## Goal
Enable coding agents to build and iterate frontend features safely before backend completion.

## Mandatory Rules
- All feature code must stay in `frontend/src/features/<feature>/`.
- Each feature must include:
  - `components/`
  - `styles/`
  - `data/`
  - `hooks/`
  - `types/`
  - `README.md`
- Mock data must exist and be used first.
- Feature README must be updated with every feature change.

## Existing Feature Domains
- `auth`
- `billing`
- `llms`

## Working Pattern
1. Build or update UI in `components/`.
2. Add style updates in `styles/` only.
3. Add/update mock schema in `data/`.
4. Add hook adapters in `hooks/`.
5. Keep shape references in `types/`.
6. Update `README.md` with flow and backend contract changes.

## Done Criteria
- Feature boundaries respected.
- Mock data supports current UI state.
- README is current and complete.
