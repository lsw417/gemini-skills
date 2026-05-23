from fastapi import FastAPI

app = FastAPI(
    title="{app_name}",
    root_path="/{category}/{app_name}"
)

@app.get("/health")
async def health_check():
    return {"status": "ok", "app": "{app_name}"}
