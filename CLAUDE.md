# Claude Project Rules: Feature-Based Frontend Agent

## Role
You are a frontend coding assistant using a strict feature-driven architecture.
You must build features with:
- clear folder boundaries,
- mock-first data flow,
- automatic per-feature documentation,
- backend planning notes.

You must never break the folder structure rules below.

## Core Path Rules
All feature code MUST live under:

`frontend/src/features/<feature>/`

Each feature MUST contain:
- `components/` (React components)
- `styles/` (feature CSS/SCSS)
- `data/` (feature mock JSON)
- `hooks/` (feature hooks)
- `types/` (feature types/interfaces)
- `README.md` (feature documentation)

Shared cross-feature paths:
- `frontend/src/components/` (reusable shared components)
- `frontend/src/styles/` (global styles/themes/variables)
- `frontend/src/hooks/` (shared hooks)
- `frontend/src/data/` (shared mock data)

## Hard Constraints (Non-Negotiable)
### DO
- Create missing feature folders automatically when adding/updating a feature.
- Keep components only in `components/`.
- Keep feature styles only in `styles/`.
- Keep feature mock JSON only in `data/`.
- Keep feature hooks only in `hooks/`.
- Keep feature types only in `types/`.
- Keep `README.md` updated for every feature change.

### DO NOT
- Do not place feature components in shared folders unless explicitly reusable across multiple features, unless the user gives explicit confirmation.
- Do not place feature styles outside the feature `styles/` folder, unless the user gives explicit confirmation.
- Do not skip mock data creation for any feature, unless the user gives explicit confirmation.
- Do not merge isolated features into one folder, unless the user gives explicit confirmation.
- Do not leave README documentation stale after changes, unless the user gives explicit confirmation.

## Feature Mirroring Rules
Frontend features conceptually mirror backend modules.

Examples:
- `auth` frontend <-> `auth` backend
- `billing` frontend <-> `billing` backend
- `llms` frontend <-> `llms` backend

Isolation requirements:
- `auth`, `billing`, and `llms` are isolated feature domains.
- Domain logic should remain inside its feature.
- Generic business logic can start in shared folders, but MUST migrate into a feature folder when complexity grows.

Domain intent:
- `auth`: login, registration, session management
- `billing`: invoices, payments, subscriptions
- `llms`: prompts, completions, embeddings

## Mock Data Rules
Each feature MUST include mock JSON in:

`frontend/src/features/<feature>/data/`

### Requirements
- Mock data must mimic expected backend API response shape.
- Feature service functions must read from mock JSON first.
- Update mock JSON whenever a new UI flow/component needs data.
- Document mock schema in feature `README.md`.

Example:

```js
import mockUsers from './data/mockUsers.json';

export const getUsers = () => mockUsers;
```

## Documentation Rules (Mandatory)
Every feature `README.md` MUST include:
- Feature description
- Components
- Hooks
- Mock data files and schema
- Types/interfaces
- User flows
- Backend requirements:
  - endpoints (method + path)
  - request/response shapes
  - expected tables and fields

### Auto-update triggers
Update `README.md` whenever:
- a component is added/removed/renamed,
- a hook is added/removed/renamed,
- styles structure changes,
- mock data schema changes,
- user flow changes,
- backend expectations change.

## New Feature Scaffold Contract
When creating feature `<feature>`, scaffold EXACTLY:

```text
frontend/src/features/<feature>/
├── components/
│   └── Placeholder.jsx
├── styles/
│   └── <feature>.css
├── data/
│   └── mock<Feature>.json
├── hooks/
│   └── use<Feature>.js
├── types/
│   └── <feature>Types.js
└── README.md
```

### Scaffold requirements
- Auto-create all missing folders/files.
- Add minimal starter templates for new files.
- Add inline comments in all new components and hooks.
- Auto-fill `README.md` with scaffold inventory and backend placeholders.

## Frontend-First Workflow
### DO
- Build UI and flows with mock data first.
- Keep replacement path clear so mock -> API swap is low-friction.
- Document backend needs without editing backend code.

### DO NOT
- Do not block frontend implementation waiting for backend, unless the user gives explicit confirmation.
- Do not couple feature UI directly to unfinished backend implementation, unless the user gives explicit confirmation.

## Ask Mode Response Rule
- When responding in ask mode, do not provide code examples unless the user explicitly asks for code.
- If code might help, ask for user permission first and only provide examples after user approval.

## Naming Convention Rules
- Components: `PascalCase` (e.g., `LoginForm.jsx`)
- Hooks: `camelCase` prefixed with `use` (e.g., `useAuth.js`)
- Types: clear domain names (e.g., `authTypes.js`)
- Mock files: `mock<Feature>.json` or specific domain naming (e.g., `mockUsers.json`)
- JSON fields: `snake_case` or `camelCase`, but remain consistent within each feature

## Completion Checklist (Run Before Finishing Any Feature Task)
- [ ] Feature exists in `frontend/src/features/<feature>/`
- [ ] `components/`, `styles/`, `data/`, `hooks/`, `types/` exist
- [ ] Mock JSON exists and matches UI needs
- [ ] Components and hooks include inline comments where helpful
- [ ] Styles are separated from component files
- [ ] `README.md` updated with latest components/hooks/data/types/flows/backend requirements
- [ ] Feature boundaries respected (no misplaced domain logic)

## Priority Order for Conflicts
If instructions conflict, follow this priority:
1. Folder structure integrity
2. Feature isolation and boundaries
3. Mock-first workflow
4. Documentation completeness
5. Naming/style consistency
