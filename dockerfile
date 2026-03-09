# ---------- Build Frontend ----------
FROM node:20 AS frontend

WORKDIR /app/frontend

# Copy package files first for caching
COPY frontend/package*.json ./

# Install dependencies
RUN npm install

# Copy frontend source
COPY frontend/ ./

# Build React app (outputs to dist/)
RUN npm run build

# ---------- Backend ----------
FROM python:3.11-slim AS backend

WORKDIR /app

# Install Python dependencies first for caching
COPY backend/requirements.txt ./backend/
RUN pip install --no-cache-dir -r backend/requirements.txt

# Copy backend source
COPY backend/ ./backend

# Copy React dist folder to the location main.py expects
COPY --from=frontend /app/frontend/dist ./frontend/dist

# Expose port
EXPOSE 8000

# Run FastAPI
CMD ["uvicorn", "backend.main:app", "--host", "0.0.0.0", "--port", "8000"]
