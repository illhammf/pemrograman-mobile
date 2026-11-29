# Backend — TabungKu Cloud

Backend **TabungKu Cloud** merupakan layanan REST API yang dibangun menggunakan **FastAPI**, **SQLAlchemy 2**, **Pydantic**, **Alembic**, dan **MySQL**. Backend ini dikembangkan sebagai bagian dari Praktikum Pemrograman Mobile Pertemuan 9.

Pada pertemuan ini, pengembangan difokuskan pada penerapan REST API untuk mengelola data kegiatan, validasi data masuk, pengelolaan skema database menggunakan migrasi, serta implementasi operasi CRUD (Create, Read, Update, Delete).

## 1. Tujuan Pengembangan

Pengembangan backend pada praktikum ini bertujuan untuk:

- Merancang endpoint REST API berdasarkan resource kegiatan.
- Menghubungkan aplikasi FastAPI dengan database MySQL menggunakan SQLAlchemy ORM.
- Mengelola perubahan struktur database menggunakan Alembic.
- Memvalidasi data dan aturan bisnis menggunakan Pydantic.
- Mengimplementasikan operasi CRUD secara lengkap.
- Menambahkan filter, pencarian, dan pagination pada endpoint daftar kegiatan.
- Menguji endpoint melalui Swagger UI.

## 2. Teknologi yang Digunakan

| Teknologi | Fungsi |
|---|---|
| Python | Bahasa pemrograman backend |
| FastAPI | Framework untuk membangun REST API |
| SQLAlchemy 2 | ORM untuk mengelola database |
| Pydantic | Validasi dan serialisasi data |
| Alembic | Pengelolaan migrasi database |
| MySQL 8.4 | Sistem manajemen basis data |
| Uvicorn | ASGI server untuk menjalankan FastAPI |
| Docker | Lingkungan eksekusi aplikasi |
| Swagger UI | Dokumentasi dan pengujian endpoint API |
| Adminer | Antarmuka pengelolaan database |

## 3. Struktur Folder Backend

```text
backend/
├── alembic/
│   ├── versions/
│   │   └── 0001_buat_tabel_kegiatan.py
│   ├── env.py
│   └── script.py.mako
│
├── app/
│   ├── routers/
│   │   ├── __init__.py
│   │   ├── health.py
│   │   └── kegiatan.py
│   │
│   ├── __init__.py
│   ├── config.py
│   ├── database.py
│   ├── main.py
│   ├── models.py
│   └── schemas.py
│
├── screenshots-per9/
├── .dockerignore
├── alembic.ini
├── Dockerfile
├── requirements.txt
└── start.sh
```

### Penjelasan Komponen

- **app/main.py** — Entry point aplikasi FastAPI dan tempat pendaftaran router.
- **app/config.py** — Mengelola konfigurasi aplikasi dan koneksi database.
- **app/database.py** — Membuat koneksi SQLAlchemy, session database, Base, dan dependency `get_db`.
- **app/models.py** — Mendefinisikan model ORM untuk tabel kegiatan dan tipe kegiatan.
- **app/schemas.py** — Mendefinisikan skema Pydantic untuk input, output, dan validasi data.
- **app/routers/health.py** — Menyediakan endpoint pemeriksaan kesehatan API dan koneksi database.
- **app/routers/kegiatan.py** — Menangani endpoint CRUD kegiatan.
- **alembic/** — Menyimpan konfigurasi dan riwayat migrasi database.
- **requirements.txt** — Daftar dependensi Python.
- **Dockerfile** — Konfigurasi image backend.
- **start.sh** — Menjalankan migrasi database sebelum memulai server API.
- **screenshots-per9/** — Dokumentasi visual proses pengembangan dan pengujian backend.

## 4. Konfigurasi Database

Backend menggunakan MySQL sebagai penyimpanan data utama.

Konfigurasi koneksi database dikelola melalui file `.env` pada direktori utama project dan dibaca oleh konfigurasi aplikasi.

Contoh variabel konfigurasi:

```env
DB_HOST=mysql
DB_PORT=3306
DB_NAME=tabungku
DB_USER=tabungku
DB_PASSWORD=password
```

Sesuaikan nilai konfigurasi dengan isi `.env` project yang digunakan.

Koneksi database dibuat menggunakan SQLAlchemy dengan `pool_pre_ping=True` untuk membantu memeriksa koneksi sebelum digunakan.

Selain itu, `SessionLocal` digunakan untuk membuat session database. Dependency `get_db` memastikan setiap request memperoleh session sendiri dan session ditutup setelah request selesai.

## 5. Model Database

Model utama yang digunakan adalah `Kegiatan`.

Tabel `kegiatan` menyimpan informasi aktivitas pengguna, termasuk aktivitas biasa, pemasukan, dan pengeluaran.

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| id | Integer | Primary key |
| judul | VARCHAR(100) | Nama kegiatan |
| tanggal | DATE | Tanggal kegiatan |
| selesai | BOOLEAN | Status penyelesaian |
| tipe | ENUM | Jenis kegiatan |
| nominal | Integer | Nilai transaksi |
| kategori | VARCHAR(30) | Kategori kegiatan |
| created_at | DATETIME | Waktu data dibuat |
| updated_at | DATETIME | Waktu data diperbarui |

### Jenis Kegiatan

Aplikasi menggunakan tiga jenis kegiatan:

| Tipe | Keterangan |
|---|---|
| `tanpa` | Kegiatan biasa tanpa transaksi |
| `pemasukan` | Kegiatan yang menghasilkan pemasukan |
| `pengeluaran` | Kegiatan yang menghasilkan pengeluaran |

Model SQLAlchemy menggunakan pendekatan deklaratif dengan `Mapped` dan `mapped_column`.

## 6. Migrasi Database dengan Alembic

Alembic digunakan untuk mengelola perubahan struktur database secara terkontrol.

Migrasi pertama menggunakan revisi:

```text
0001_buat_tabel_kegiatan.py
```

Revisi tersebut bertugas membuat tabel `kegiatan` beserta kolom dan indeks tanggal.

Beberapa perintah Alembic yang digunakan:

```bash
# Melihat revisi yang sedang aktif
docker compose exec api alembic current

# Menjalankan seluruh migrasi yang belum diterapkan
docker compose exec api alembic upgrade head

# Memeriksa kesesuaian model dengan database
docker compose exec api alembic check
```

Migrasi juga dijalankan otomatis melalui `start.sh` ketika container API dimulai.

Urutan proses startup:

1. Container API dijalankan.
2. Script `start.sh` dieksekusi.
3. Alembic menjalankan `upgrade head`.
4. Setelah migrasi berhasil, Uvicorn menjalankan FastAPI.

Penggunaan `set -e` pada script memastikan proses startup berhenti apabila migrasi mengalami kegagalan.

## 7. Validasi Data dengan Pydantic

Pydantic digunakan untuk memeriksa data yang diterima dari client sebelum diproses oleh backend.

Skema yang digunakan:

| Skema | Fungsi |
|---|---|
| `KegiatanBase` | Struktur dasar data kegiatan |
| `KegiatanInput` | Validasi data untuk POST dan PUT |
| `KegiatanPatch` | Data parsial untuk PATCH |
| `KegiatanOut` | Format data yang dikembalikan API |

### Aturan Validasi

Backend menerapkan beberapa aturan bisnis:

1. Judul kegiatan tidak boleh kosong atau hanya berisi spasi.
2. Judul kegiatan dibatasi maksimal 100 karakter.
3. Nominal tidak boleh negatif.
4. Nominal untuk pemasukan dan pengeluaran harus lebih dari nol.
5. Kegiatan pemasukan menggunakan kategori `-`.
6. Kegiatan pengeluaran hanya menerima kategori:
   - Makan
   - Transport
   - Belajar
   - Hiburan
   - Lainnya
7. Kegiatan dengan tipe `tanpa` tidak memerlukan nominal transaksi dan kategori akan dinormalisasi menjadi `-`.

Jika data tidak memenuhi aturan validasi, FastAPI mengembalikan HTTP `422 Unprocessable Entity`.

### Validasi PATCH

Endpoint PATCH menerapkan validasi ulang terhadap gabungan data lama dan perubahan yang dikirim.

Dengan demikian, perubahan parsial tetap mengikuti aturan bisnis yang sama dengan POST dan PUT.

Contohnya, perubahan nominal pengeluaran menjadi nol akan ditolak dengan HTTP `422`.

## 8. Dokumentasi Endpoint API

Backend menyediakan endpoint pemeriksaan kesehatan dan pengelolaan kegiatan.

### Health Check

| Method | Endpoint | Fungsi |
|---|---|---|
| GET | `/health` | Memeriksa status API dan koneksi database |

### Kegiatan

| Method | Endpoint | Fungsi | Status Sukses |
|---|---|---|---|
| GET | `/kegiatan` | Mengambil daftar kegiatan | 200 |
| POST | `/kegiatan` | Menambahkan kegiatan | 201 |
| GET | `/kegiatan/{kegiatan_id}` | Mengambil detail kegiatan | 200 |
| PUT | `/kegiatan/{kegiatan_id}` | Mengganti seluruh data kegiatan | 200 |
| PATCH | `/kegiatan/{kegiatan_id}` | Mengubah sebagian data kegiatan | 200 |
| DELETE | `/kegiatan/{kegiatan_id}` | Menghapus kegiatan | 204 |

### Parameter GET `/kegiatan`

Endpoint daftar kegiatan mendukung beberapa parameter opsional:

| Parameter | Tipe | Fungsi |
|---|---|---|
| tanggal | Date | Filter berdasarkan tanggal |
| tipe | Enum | Filter berdasarkan jenis kegiatan |
| q | String | Pencarian berdasarkan judul |
| limit | Integer | Membatasi jumlah data yang dikembalikan |
| offset | Integer | Menentukan posisi awal pengambilan data |

Nilai default `limit` adalah 50, dengan batas maksimal 200 data.

Endpoint juga mengembalikan header `X-Total-Count` yang berisi jumlah data yang sesuai dengan filter sebelum pagination diterapkan.

## 9. Menjalankan Backend

Seluruh layanan dijalankan melalui Docker Compose dari direktori utama project `tabungku-cloud`.

```bash
# Membangun dan menjalankan container
docker compose up -d --build

# Melihat status container
docker compose ps

# Melihat log API
docker compose logs -f api
```

Jika container sudah berjalan, backend dapat diakses melalui alamat berikut:

| Layanan | Alamat |
|---|---|
| FastAPI | http://localhost:8000 |
| Swagger UI | http://localhost:8000/docs |
| ReDoc | http://localhost:8000/redoc |
| Adminer | http://localhost:8081 |

Untuk menghentikan seluruh layanan:

```bash
docker compose down
```

## 10. Pengujian API dengan Swagger UI

Pengujian dilakukan menggunakan Swagger UI yang disediakan oleh FastAPI.

Alamat:

```text
http://localhost:8000/docs
```

Pengujian mencakup operasi CRUD, validasi input, filter tanggal, dan pagination.

### Hasil Pengujian

| No. | Skenario Pengujian | Hasil yang Diperoleh | Status |
|---:|---|---|---|
| 1 | POST kegiatan pengeluaran | HTTP 201 Created | PASS |
| 2 | POST pemasukan dengan kategori Makan | HTTP 201, kategori dinormalisasi menjadi `-` | PASS |
| 3 | POST dengan judul berisi spasi | HTTP 422, judul wajib diisi | PASS |
| 4 | POST pengeluaran dengan kategori tidak valid | HTTP 422, kategori ditolak | PASS |
| 5 | PATCH mengubah status selesai | HTTP 200, status berhasil diperbarui | PASS |
| 6 | PATCH nominal tidak valid | HTTP 422, perubahan ditolak | PASS |
| 7 | GET daftar kegiatan dengan filter dan pagination | HTTP 200, pagination dan `X-Total-Count` sesuai | PASS |
| 8 | DELETE kegiatan | HTTP 204, data berhasil dihapus | PASS |
| 9 | Verifikasi DELETE | HTTP 404, data tidak ditemukan | PASS |

**Kesimpulan pengujian:** Seluruh sembilan pemeriksaan yang didokumentasikan berhasil sesuai hasil pengujian pada Swagger UI.

## 11. Dokumentasi Screenshot

Bukti implementasi dan pengujian backend disimpan pada direktori:

```text
backend/screenshots-per9/
```

Screenshot digunakan untuk mendokumentasikan proses pengembangan, konfigurasi, serta hasil pengujian endpoint API.

## 12. Kesimpulan

Pada Praktikum Pemrograman Mobile Pertemuan 9, backend TabungKu Cloud berhasil dikembangkan menggunakan FastAPI, SQLAlchemy, Pydantic, Alembic, dan MySQL.

Implementasi telah mencakup pengelolaan session database, pemetaan model ORM, migrasi database, validasi aturan bisnis, serta endpoint CRUD lengkap dengan filter dan pagination.

Berdasarkan pengujian melalui Swagger UI, seluruh skenario yang telah dilaksanakan memberikan hasil sesuai harapan. Backend ini menjadi fondasi untuk pengembangan lapisan komunikasi API pada aplikasi Flutter di tahap praktikum berikutnya.

---

**Project:** TabungKu Cloud  
**Mata Kuliah:** Pemrograman Mobile  
**Praktikum:** Pertemuan 9  
**Fokus:** REST API CRUD dengan FastAPI, SQLAlchemy, dan Alembic
