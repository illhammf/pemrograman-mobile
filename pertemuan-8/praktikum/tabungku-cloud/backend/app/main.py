
from fastapi import FastAPI

from .routers import health, kegiatan

app = FastAPI(
    title="TabungKu API",
    version="0.1.0",
)

@app.get("/")
def beranda():
    return {
        "pesan": "Selamat datang di TabungKu API. Dokumentasi: /docs"
    }

app.include_router(health.router)
app.include_router(kegiatan.router)

# Sekarang main.py bertugas sebagai pusat pendaftaran router. Endpoint health dan kegiatan dikelola di file masing-masing.