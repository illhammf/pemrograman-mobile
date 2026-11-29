from sqlalchemy import create_engine
from sqlalchemy.orm import DeclarativeBase, sessionmaker

from .config import settings

# pool_pre_ping: cek koneksi sebelum dipakai,
# berguna bila MySQL sempat restart.
engine = create_engine(settings.database_url, pool_pre_ping=True)

SessionLocal = sessionmaker(
    bind=engine,
    autoflush=False,
    expire_on_commit=False,
)


class Base(DeclarativeBase):
    """Kelas induk semua model tabel."""


def get_db():
    """Dependency FastAPI: satu session per request, selalu ditutup."""
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()

"""
Memahami kode yang buat

Komponen:	                Fungsi:
create_engine()	            Membuat koneksi engine SQLAlchemy ke MySQL.
pool_pre_ping=True	        Memeriksa koneksi sebelum digunakan.
SessionLocal	            Membuat session database untuk setiap kebutuhan.
autoflush=False	            Tidak melakukan flush otomatis sebelum query.
expire_on_commit=False	    Mempertahankan nilai atribut objek setelah commit.
DeclarativeBase	            Menjadi kelas induk model ORM.
get_db()	                Menyediakan session database untuk FastAPI.
db.close()	                Menutup session setelah request selesai.
"""