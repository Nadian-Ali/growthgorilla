# Environment Plan

## Environments
- `development`: local machine only for now.
- `staging`: placeholder values for future pre-production.
- `production`: placeholder values for future live environment.

## Backend Variables
- `APP_ENV`: app mode (`development|staging|production`)
- `API_HOST`: bind host
- `API_PORT`: bind port
- `CORS_ORIGINS`: allowed frontend origins
- `DATABASE_URL`: PostgreSQL connection string
- `LOG_LEVEL`: app logging verbosity

## Frontend Variables
- `VITE_APP_ENV`: frontend mode label
- `VITE_APP_NAME`: display/app name
- `VITE_API_BASE_URL`: backend base URL

## File Matrix
- `backend/.env.example`
- `backend/.env.development`
- `backend/.env.staging`
- `backend/.env.production`
- `frontend/.env.example`
- `frontend/.env.development`
- `frontend/.env.staging`
- `frontend/.env.production`

## Notes
- Keep secrets out of git.
- Use `.env.example` files as the baseline contract.
- Replace staging/prod placeholders only when infra is ready.
