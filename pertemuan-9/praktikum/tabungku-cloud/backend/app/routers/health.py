
from datetime import datetime

from fastapi import APIRouter, HTTPException
from sqlalchemy import text
from sqlalchemy.exc import SQLAlchemyError

from ..database import engine

router = APIRouter(tags=["health"])

@router.get("/health")
def health():
    """Memeriksa status API dan koneksi database MySQL."""
    waktu_server = datetime.now().isoformat(timespec="seconds")

    try:
        with engine.connect() as koneksi:
            hasil = koneksi.execute(text("SELECT VERSION()"))
            mysql_version = hasil.scalar_one()

        return {
            "status": "ok",
            "waktu_server": waktu_server,
            "database": "connected",
            "mysql_version": mysql_version,
        }

    except SQLAlchemyError as error:
        raise HTTPException(
            status_code=503,
            detail={
                "status": "error",
                "waktu_server": waktu_server,
                "database": "error",
                "detail": str(error),
            },
        ) from error
        
        
# Dengan pemisahan ini, endpoint /health tetap tersedia, tetapi tidak lagi bercampur dengan endpoint kegiatan.