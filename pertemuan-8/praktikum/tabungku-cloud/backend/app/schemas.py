from datetime import date, datetime

from pydantic import (
    BaseModel,
    ConfigDict,
    Field,
    field_validator,
    model_validator,
)

from .models import Tipe


KATEGORI_PENGELUARAN = [
    "Makan",
    "Transport",
    "Belajar",
    "Hiburan",
    "Lainnya",
] # Jika tipe kegiatan adalah pemasukan, kategori otomatis diatur menjadi -.


class KegiatanBase(BaseModel):
    judul: str = Field(
        min_length=1,
        max_length=100,
        examples=["Makan siang"],
    )
    tanggal: date = Field(examples=["2026-10-06"])
    selesai: bool = False
    tipe: Tipe = Tipe.tanpa
    nominal: int = Field(default=0, ge=0, examples=[15000])
    kategori: str = Field(default="-", examples=["Makan"])


class KegiatanInput(KegiatanBase):
    """Data dari klien untuk POST dan PUT."""

    @field_validator("judul")
    @classmethod
    def judul_tidak_kosong(cls, v: str) -> str:
        v = v.strip() # Dengan .strip(), spasi di awal dan akhir judul dihapus. Judul yang hanya berisi spasi akan ditolak.
        if not v:
            raise ValueError("judul wajib diisi")
        return v

    @model_validator(mode="after")
    def cek_aturan_bisnis(self):
        if self.tipe == Tipe.tanpa: # Kegiatan biasa tidak memiliki nominal maupun kategori transaksi.
            self.nominal = 0
            self.kategori = "-"
            return self

        if self.nominal <= 0: # Nominal harus lebih besar dari nol apabila tipe kegiatan adalah pemasukan atau pengeluaran.
            raise ValueError(
                "nominal wajib lebih dari 0 untuk pemasukan/pengeluaran"
            )

        if self.tipe == Tipe.pemasukan:
            self.kategori = "-"
        elif self.kategori not in KATEGORI_PENGELUARAN:
            raise ValueError(
                "kategori pengeluaran harus salah satu dari: "
                + ", ".join(KATEGORI_PENGELUARAN)
            )

        return self


class KegiatanPatch(BaseModel):
    """PATCH: semua field opsional, hanya yang dikirim yang diubah."""

    judul: str | None = None
    tanggal: date | None = None
    selesai: bool | None = None
    tipe: Tipe | None = None
    nominal: int | None = None
    kategori: str | None = None


class KegiatanOut(KegiatanBase):
    model_config = ConfigDict(from_attributes=True)
    # Konfigurasi ini memungkinkan Pydantic membentuk objek KegiatanOut langsung dari objek SQLAlchemy.
    # Jadi, kita tidak perlu mengubah setiap kolom database menjadi dictionary secara manual sebelum mengirim respons API.

    id: int
    created_at: datetime
    updated_at: datetime

"""
Memahami empat skema
Skema	            Kegunaan
KegiatanBase	    Struktur dasar data kegiatan.
KegiatanInput	    Validasi data untuk POST dan PUT.
KegiatanPatch	    Menerima perubahan sebagian data.
KegiatanOut	        Struktur respons yang dikirim API ke client.
"""