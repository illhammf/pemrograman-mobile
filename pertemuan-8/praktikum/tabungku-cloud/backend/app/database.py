from sqlalchemy import create_engine

from .config import settings


# Memeriksa koneksi sebelum digunakan.
engine = create_engine(
    settings.database_url,
    pool_pre_ping=True,
)
