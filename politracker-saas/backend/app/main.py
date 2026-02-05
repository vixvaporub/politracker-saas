from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.core.config import settings

app = FastAPI(
    title="PolitTracker SaaS API",
    version="1.0.0",
    description="API multi-tenant pour le suivi de programmes politiques"
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=settings.get_cors_origins(),
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.get("/")
def root():
    return {
        "message": "Bienvenue sur PolitTracker API",
        "docs": "/docs"
    }

@app.get("/health")
def health_check():
    return {"status": "healthy"}