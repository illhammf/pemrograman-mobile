from logging.config import fileConfig

from alembic import context
from sqlalchemy import create_engine

from app import models  # noqa: F401, memastikan model Kegiatan terdaftar pada Base.metadata ketika Alembic memeriksa struktur database.
from app.config import settings
from app.database import Base

config = context.config

if config.config_file_name is not None:
    fileConfig(config.config_file_name)

target_metadata = Base.metadata


def run_migrations_online() -> None:
    engine = create_engine(settings.database_url)

    with engine.connect() as connection:
        context.configure(
            connection=connection,
            target_metadata=target_metadata,
        )

        with context.begin_transaction():
            context.run_migrations()


run_migrations_online()

"""
Mengapa URL database tidak ditulis di alembic.ini?

Karena modul mengarahkan agar URL dibaca dari konfigurasi aplikasi melalui settings.database_url. 
Dengan begitu, konfigurasi koneksi tetap memiliki satu sumber.
"""