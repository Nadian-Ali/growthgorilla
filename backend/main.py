import os
from fastapi import FastAPI
from fastapi.staticfiles import StaticFiles
from fastapi.responses import FileResponse
from pathlib import Path

app = FastAPI()

# Path to React build folder
build_path = Path(__file__).parent.parent / "frontend" / "dist"

# Mount static assets only when a frontend production build exists.
assets_path = build_path / "assets"
if assets_path.exists():
    app.mount("/assets", StaticFiles(directory=assets_path), name="assets")

# Health check
@app.get("/health")
def health_check():
    return {
        "status": "healthy",
        "message": "GrowthGorilla API is running",
        "environment": os.getenv("APP_ENV", "development"),
    }

# Catch-all route for SPA
@app.get("/{full_path:path}")
def serve_frontend(full_path: str):
    if not build_path.exists():
        return {
            "message": "Frontend build not found. Run frontend locally with Vite for development.",
            "hint": "cd frontend && npm run dev",
        }

    requested_file = build_path / full_path
    if requested_file.is_file():
        return FileResponse(requested_file)
    return FileResponse(build_path / "index.html", media_type="text/html")
