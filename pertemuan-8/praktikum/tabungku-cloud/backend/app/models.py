import enum
from datetime import date, datetime

from sqlalchemy import Date, DateTime, Enum, String, func
from sqlalchemy.orm import Mapped, mapped_column

from .database import Base


class Tipe(str, enum.Enum): # artinya kolom tipe hanya menggunakan string yang sudah ditentukan di enum ini.
    tanpa = "tanpa"
    pemasukan = "pemasukan"
    pengeluaran = "pengeluaran"


class Kegiatan(Base):
    __tablename__ = "kegiatan"

    id: Mapped[int] = mapped_column(primary_key=True)
    judul: Mapped[str] = mapped_column(String(100))
    tanggal: Mapped[date] = mapped_column(Date, index=True) # Kita menggunakan index=True karena query aplikasi nantinya sering melakukan penyaringan berdasarkan tanggal.
                                                            # Dengan adanya index, database dapat melakukan pencarian berdasarkan tanggal dengan lebih efisien.
    selesai: Mapped[bool] = mapped_column(default=False)
    tipe: Mapped[Tipe] = mapped_column(Enum(Tipe), default=Tipe.tanpa)
    nominal: Mapped[int] = mapped_column(default=0)
    kategori: Mapped[str] = mapped_column(String(30), default="-")
    created_at: Mapped[datetime] = mapped_column( # created_at menyimpan waktu ketika data dibuat.
        DateTime,
        server_default=func.now(),
    )
    updated_at: Mapped[datetime] = mapped_column( # updated_at menyimpan waktu pembuatan awal dan diperbarui ketika objek diubah melalui SQLAlchemy.
        DateTime,
        server_default=func.now(),
        onupdate=func.now(),
    )

"""
Memahami struktur model
Model Kegiatan merepresentasikan tabel kegiatan pada database MySQL.

Berikut pemetaan kolomnya:
Kolom	    Tipe Python	        Tipe Database	        Keterangan
id	        int	                Integer	                Primary key.
judul	    str	                VARCHAR(100)	        Nama kegiatan.
tanggal	    date	            DATE	                Tanggal kegiatan.
selesai	    bool	            BOOLEAN	                Status kegiatan.
tipe	    Tipe	            ENUM	                Jenis transaksi.
nominal	    int	                Integer	                Nilai nominal.
kategori	str	                VARCHAR(30)	            Kategori kegiatan.
created_at	datetime	        DATETIME	            Waktu pembuatan data.
updated_at	datetime	        DATETIME	            Waktu pembaruan data.
"""