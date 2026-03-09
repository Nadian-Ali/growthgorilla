# Auth Feature

## Feature Description
Authentication domain for login, registration, and session management flows.

## Components
- `components/Placeholder.jsx`: starter UI surface for auth sketches.

## Hooks
- `hooks/useAuth.js`: mock-first auth session and user data access.

## Mock Data Files and Schema
- `data/mockAuth.json`
- Schema:
  - `users[]`: `id`, `email`, `full_name`, `role`
  - `session`: `is_authenticated`, `token`

## Types/Interfaces
- `types/authTypes.js`: reference shape for auth entities.

## User Flows
- View login and registration concepts in placeholder screens.
- Read mock session state before backend integration.

## Backend Requirements
### Endpoints
- `POST /auth/login`
- `POST /auth/register`
- `POST /auth/logout`
- `GET /auth/me`

### Request/Response Shapes
- Login request: `email`, `password`
- Login response: `access_token`, `token_type`, `user`
- Current user response: `id`, `email`, `full_name`, `role`

### Expected Tables and Fields
- `users`: `id`, `email`, `password_hash`, `full_name`, `role`, `created_at`
- `sessions`: `id`, `user_id`, `access_token_hash`, `expires_at`, `created_at`
