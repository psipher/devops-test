from fastapi import FastAPI
import os

app = FastAPI(title="DevOps Assessment App")

VERSION = os.getenv("APP_VERSION", "v1.0.0")
DEPLOYMENT_TYPE = os.getenv("DEPLOYMENT_TYPE", "stable")

@app.get("/healthz")
def healthz():
    return {"status": "ok"}

@app.get("/")
def root():
    return {
        "message": "DevOps Assessment App",
        "version": VERSION,
        "deployment": DEPLOYMENT_TYPE
    }

@app.get("/version")
def version():
    return {
        "version": VERSION,
        "deployment": DEPLOYMENT_TYPE
    }