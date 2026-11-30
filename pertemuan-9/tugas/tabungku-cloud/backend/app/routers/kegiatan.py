from datetime import date
from fastapi.exceptions import RequestValidationError

from fastapi import (
    APIRouter,
    Depends,
    HTTPException,
    Query,
    Request,
    Response,
    status,
)
from pydantic import ValidationError
from sqlalchemy import func, select
from sqlalchemy.orm import Session

from ..database import get_db
from ..models import Kegiatan, Tipe
from ..schemas import KegiatanInput, KegiatanOut, KegiatanPatch

router = APIRouter(prefix="/kegiatan", tags=["kegiatan"])

def _ambil_atau_404(db: Session, kegiatan_id: int) -> Kegiatan:
    """Mengambil kegiatan berdasarkan ID atau mengembalikan 404."""
    k = db.get(Kegiatan, kegiatan_id)

    if k is None:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Kegiatan tidak ditemukan",
        )

    return k

@router.get("", response_model=list[KegiatanOut])
def daftar_kegiatan(
    response: Response,
    tanggal: date | None = None,
    tipe: Tipe | None = None,
    selesai: bool | None = None,
    q: str | None = Query(None, description="Cari di judul"),
    limit: int = Query(50, ge=1, le=200),
    offset: int = Query(0, ge=0),
    db: Session = Depends(get_db),
):
    """Mengambil daftar kegiatan dengan filter dan pagination."""
    stmt = select(Kegiatan)

    if tanggal:
        stmt = stmt.where(Kegiatan.tanggal == tanggal)

    if tipe:
        stmt = stmt.where(Kegiatan.tipe == tipe)
    
    if selesai is not None:
        stmt = stmt.where(Kegiatan.selesai == selesai)

    if q:
        stmt = stmt.where(Kegiatan.judul.contains(q))

    total = db.scalar(
        select(func.count()).select_from(stmt.subquery())
    )

    response.headers["X-Total-Count"] = str(total)

    stmt = (
        stmt.order_by(Kegiatan.selesai, Kegiatan.id.desc())
        .limit(limit)
        .offset(offset)
    )

    return db.scalars(stmt).all()

@router.post(
    "",
    response_model=KegiatanOut,
    status_code=status.HTTP_201_CREATED,
)
def tambah_kegiatan(
    data: KegiatanInput,
    db: Session = Depends(get_db),
):
    """Menyimpan kegiatan baru."""
    k = Kegiatan(**data.model_dump())

    db.add(k)
    db.commit()
    db.refresh(k)

    return k

@router.get("/{kegiatan_id}", response_model=KegiatanOut)
def detail_kegiatan(
    kegiatan_id: int,
    db: Session = Depends(get_db),
):
    """Mengambil detail satu kegiatan."""
    return _ambil_atau_404(db, kegiatan_id)

@router.put("/{kegiatan_id}", response_model=KegiatanOut)
def ubah_kegiatan(
    kegiatan_id: int,
    data: KegiatanInput,
    db: Session = Depends(get_db),
):
    """Mengganti seluruh data kegiatan."""
    k = _ambil_atau_404(db, kegiatan_id)

    for kolom, nilai in data.model_dump().items():
        setattr(k, kolom, nilai)

    db.commit()
    db.refresh(k)

    return k

@router.patch("/{kegiatan_id}", response_model=KegiatanOut)
def ubah_sebagian(
    kegiatan_id: int,
    data: KegiatanPatch,
    db: Session = Depends(get_db),
):
    """Mengubah sebagian data kegiatan."""
    k = _ambil_atau_404(db, kegiatan_id)

    gabungan = KegiatanOut.model_validate(k).model_dump()
    gabungan.update(data.model_dump(exclude_unset=True))

    try:
        # Validasi ulang agar aturan bisnis tetap berlaku.
        valid = KegiatanInput.model_validate(gabungan)

    except ValidationError as e:
        raise RequestValidationError(
            e.errors(
                include_url=False,
                include_context=False,
            )
        ) from e

    for kolom, nilai in valid.model_dump().items():
        setattr(k, kolom, nilai)

    db.commit()
    db.refresh(k)

    return k

@router.delete(
    "/{kegiatan_id}",
    status_code=status.HTTP_204_NO_CONTENT,
)
def hapus_kegiatan(
    kegiatan_id: int,
    db: Session = Depends(get_db),
):
    """Menghapus kegiatan berdasarkan ID."""
    db.delete(_ambil_atau_404(db, kegiatan_id))
    db.commit()
    return Response(status_code=status.HTTP_204_NO_CONTENT)

"""
Catatan implementasi PATCH: 
Modul menggunakan RequestValidationError untuk mengubah kesalahan validasi menjadi respons FastAPI 422. 
Pada kode di atas, kita menggunakan HTTPException dengan status 422 dan detail kesalahan Pydantic. 
Hasil HTTP-nya tetap 422, tetapi bentuk detail responsnya bisa berbeda dari validasi bawaan FastAPI. 
Jika ingin sama persis dengan modul, sesuaikan setelah pengujian.
"""