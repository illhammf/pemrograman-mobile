# TabungKu Cloud

**TabungKu Cloud** merupakan pengembangan aplikasi pengelolaan kegiatan dan keuangan pribadi berbasis Flutter dengan dukungan backend REST API. Project ini dikembangkan secara bertahap dalam rangka Praktikum Pemrograman Mobile, dengan memanfaatkan Flutter, FastAPI, MySQL, SQLAlchemy, Pydantic, dan Alembic.

Pada Pertemuan 9, pengembangan difokuskan pada pembangunan REST API untuk pengelolaan data kegiatan, penerapan ORM, migrasi database, validasi aturan bisnis, serta implementasi operasi CRUD.

---

## 1. Project Overview

TabungKu Cloud merupakan aplikasi yang dirancang untuk membantu pengguna mengelola aktivitas sehari-hari serta mencatat pemasukan dan pengeluaran.

Project ini dikembangkan dengan pendekatan pemisahan antara aplikasi mobile dan backend sehingga komunikasi data dapat dilakukan melalui layanan API.

### Fitur Utama

- Pengelolaan kegiatan sehari-hari.
- Pencatatan pemasukan.
- Pencatatan pengeluaran.
- Pengelompokan transaksi berdasarkan kategori.
- Pengelolaan status penyelesaian kegiatan.
- REST API untuk operasi CRUD kegiatan.
- Validasi data dan aturan bisnis.
- Filter, pencarian, dan pagination data kegiatan.
- Pengelolaan database menggunakan MySQL dan Alembic.

## 2. Tujuan Pengembangan

Pengembangan TabungKu Cloud pada Praktikum Pemrograman Mobile bertujuan untuk:

1. Mengembangkan aplikasi mobile menggunakan Flutter.
2. Memahami komunikasi antara aplikasi mobile dan backend.
3. Membangun REST API menggunakan FastAPI.
4. Menghubungkan backend dengan MySQL menggunakan SQLAlchemy ORM.
5. Mengelola perubahan struktur database menggunakan Alembic.
6. Menerapkan validasi data menggunakan Pydantic.
7. Mengimplementasikan endpoint CRUD dengan standar HTTP.
8. Mempersiapkan lapisan layanan API pada Flutter.

## 3. Teknologi yang Digunakan

| Teknologi | Fungsi |
|---|---|
| Flutter | Pengembangan aplikasi mobile |
| Dart | Bahasa pemrograman Flutter |
| Python | Bahasa pemrograman backend |
| FastAPI | Framework REST API |
| SQLAlchemy 2 | ORM database |
| Pydantic | Validasi dan serialisasi data |
| Alembic | Migrasi database |
| MySQL 8.4 | Database backend |
| Docker Compose | Menjalankan layanan dalam container |
| Uvicorn | Menjalankan aplikasi FastAPI |
| Swagger UI | Dokumentasi dan pengujian API |
| Adminer | Antarmuka pengelolaan database |

## 4. Arsitektur Sistem

TabungKu Cloud dikembangkan dengan pemisahan komponen aplikasi mobile dan backend.

```text
                TABUNGKU CLOUD
                       |
          +------------+------------+
          |                         |
     MOBILE APP                 BACKEND API
       Flutter                    FastAPI
          |                         |
       Dart Model              Pydantic Schema
          |                         |
     SQLite / API Layer        SQLAlchemy ORM
          |                         |
          |                       MySQL
          |                         |
          +------ REST API ---------+
                  HTTP / JSON
```

**Keterangan:**

- **Flutter:** Menangani aplikasi mobile dan antarmuka pengguna.
- **Dart Model:** Mengelola representasi data pada aplikasi.
- **API Layer:** Menyiapkan komunikasi aplikasi dengan backend.
- **FastAPI:** Menyediakan endpoint REST API.
- **Pydantic:** Memvalidasi data masuk dan membentuk respons.
- **SQLAlchemy:** Menghubungkan objek Python dengan tabel database.
- **MySQL:** Menyimpan data kegiatan.
- **Alembic:** Mengelola perubahan struktur database.

**Catatan implementasi Pertemuan 9:** Modul menetapkan bahwa UI Flutter belum diubah dan masih menggunakan SQLite. Pada tahap ini, backend REST API dan lapisan layanan API Flutter dikembangkan sebagai persiapan integrasi berikutnya.

## 5. Struktur Folder Project

```text
tabungku-cloud/
│
├── backend/
│   ├── alembic/
│   │   └── versions/
│   ├── app/
│   │   ├── routers/
│   │   ├── config.py
│   │   ├── database.py
│   │   ├── main.py
│   │   ├── models.py
│   │   └── schemas.py
│   ├── screenshots-per9/
│   ├── alembic.ini
│   ├── Dockerfile
│   ├── requirements.txt
│   └── start.sh
│
├── docs/
│   └── screenshots/
│
├── mobile/
│   └── ...
│
├── .env
├── .env.example
├── .gitignore
├── docker-compose.yml
└── README.md
```

### Penjelasan Direktori

| Direktori/File | Keterangan |
|---|---|
| `backend/` | Source code REST API menggunakan FastAPI |
| `backend/app/` | Modul utama aplikasi backend |
| `backend/app/routers/` | Kumpulan endpoint API |
| `backend/alembic/` | Konfigurasi dan file migrasi database |
| `backend/screenshots-per9/` | Bukti pengujian endpoint backend |
| `docs/` | Dokumentasi project |
| `mobile/` | Source code aplikasi Flutter |
| `.env` | Konfigurasi environment lokal |
| `.env.example` | Contoh konfigurasi environment |
| `docker-compose.yml` | Konfigurasi layanan Docker |
| `README.md` | Dokumentasi utama project |

## 6. Backend REST API

Backend dibangun menggunakan FastAPI dengan pendekatan REST API.

Pada Pertemuan 9, resource utama yang dikelola adalah `kegiatan`.

### Endpoint API

| Method | Endpoint | Fungsi |
|---|---|---|
| GET | `/health` | Memeriksa status API dan database |
| GET | `/kegiatan` | Mengambil daftar kegiatan |
| POST | `/kegiatan` | Menambahkan kegiatan |
| GET | `/kegiatan/{id}` | Mengambil detail kegiatan |
| PUT | `/kegiatan/{id}` | Mengganti seluruh data kegiatan |
| PATCH | `/kegiatan/{id}` | Mengubah sebagian data kegiatan |
| DELETE | `/kegiatan/{id}` | Menghapus kegiatan |

### Fitur Endpoint Daftar Kegiatan

Endpoint GET `/kegiatan` mendukung:

- Filter berdasarkan tanggal.
- Filter berdasarkan tipe kegiatan.
- Pencarian berdasarkan judul.
- Pagination menggunakan `limit` dan `offset`.
- Informasi jumlah data melalui header `X-Total-Count`.

### Aturan Bisnis

Backend menerapkan aturan validasi berikut:

- Judul kegiatan tidak boleh kosong.
- Nominal pemasukan dan pengeluaran harus lebih dari nol.
- Kategori pengeluaran dibatasi pada kategori yang telah ditentukan.
- Kategori pemasukan dinormalisasi menjadi `-`.
- Kegiatan biasa (`tanpa`) tidak memerlukan nominal transaksi.

Untuk dokumentasi implementasi backend secara lebih rinci, lihat:

[Dokumentasi Backend](backend/README.md)

## 7. Database dan Migrasi

Project menggunakan MySQL 8.4 sebagai database backend.

SQLAlchemy digunakan untuk pemetaan tabel ke kelas Python, sedangkan Alembic digunakan untuk mengelola perubahan struktur database.

Tabel utama yang digunakan adalah `kegiatan`, dengan kolom:

- `id`
- `judul`
- `tanggal`
- `selesai`
- `tipe`
- `nominal`
- `kategori`
- `created_at`
- `updated_at`

Migrasi awal dikelola melalui file:

```text
backend/alembic/versions/0001_buat_tabel_kegiatan.py
```

Setiap perubahan struktur database dikelola melalui revisi Alembic agar perubahan dapat diterapkan secara konsisten.

## 8. Persiapan Lingkungan

Sebelum menjalankan project, pastikan perangkat telah memiliki:

- Flutter SDK.
- Dart SDK.
- Python (untuk pengembangan backend lokal jika diperlukan).
- Docker dan Docker Compose.
- Git.
- Visual Studio Code atau editor lainnya.

Periksa instalasi Flutter:

```bash
flutter --version
flutter doctor
```

Periksa Docker:

```bash
docker --version
docker compose version
```

## 9. Konfigurasi Environment

Buat file `.env` berdasarkan template yang tersedia:

```bash
cp .env.example .env
```

Sesuaikan nilai konfigurasi database dengan kebutuhan lingkungan lokal.

Contoh konfigurasi:

```env
DB_HOST=mysql
DB_PORT=3306
DB_NAME=tabungku
DB_USER=tabungku
DB_PASSWORD=password
```

Pastikan nama variabel sesuai dengan konfigurasi backend yang digunakan.

**Keamanan:** File `.env` tidak boleh berisi kredensial asli ketika project dipublikasikan ke repository publik. Gunakan `.env.example` sebagai template.

## 10. Menjalankan Project

### Menjalankan Backend dengan Docker Compose

Buka terminal pada direktori utama `tabungku-cloud`, kemudian jalankan:

```bash
# Build dan menjalankan container
docker compose up -d --build

# Memeriksa status container
docker compose ps

# Melihat log API
docker compose logs -f api
```

Docker Compose menjalankan layanan backend, MySQL, dan Adminer sesuai konfigurasi project.

### Mengakses Layanan

| Layanan | URL |
|---|---|
| FastAPI | http://localhost:8000 |
| Swagger UI | http://localhost:8000/docs |
| ReDoc | http://localhost:8000/redoc |
| Adminer | http://localhost:8081 |

### Menghentikan Layanan

```bash
docker compose down
```

Perintah tersebut menghentikan container tanpa menghapus volume database.

Untuk menghapus volume database, gunakan perintah berikut dengan hati-hati:

```bash
docker compose down -v
```

Perintah tersebut dapat menghapus data database yang tersimpan di volume Docker.

## 11. Pengujian Backend

Pengujian endpoint dilakukan menggunakan Swagger UI.

Alamat:

```text
http://localhost:8000/docs
```

Skenario pengujian mencakup:

| No. | Pengujian | Hasil |
|---:|---|---|
| 1 | POST kegiatan pengeluaran | HTTP 201 |
| 2 | POST pemasukan dengan kategori Makan | HTTP 201 |
| 3 | POST judul berisi spasi | HTTP 422 |
| 4 | POST kategori pengeluaran tidak valid | HTTP 422 |
| 5 | PATCH status selesai | HTTP 200 |
| 6 | PATCH nominal tidak valid | HTTP 422 |
| 7 | GET dengan filter tanggal dan pagination | HTTP 200 |
| 8 | DELETE kegiatan | HTTP 204 |
| 9 | GET detail setelah DELETE | HTTP 404 |

Seluruh sembilan pemeriksaan tersebut telah dilakukan dan memberikan hasil sesuai harapan.

Bukti pengujian tersedia di:

```text
backend/screenshots-per9/
```

## 12. Dokumentasi Project

Dokumentasi project dibagi menjadi beberapa bagian:

| Dokumentasi | Lokasi |
|---|---|
| Dokumentasi utama TabungKu Cloud | `README.md` |
| Dokumentasi backend | `backend/README.md` |
| Screenshot pengujian backend | `backend/screenshots-per9/` |
| Dokumentasi screenshot project | `docs/screenshots/` |

## 13. Pengembangan Selanjutnya

Pengembangan TabungKu Cloud dilakukan secara bertahap mengikuti materi Praktikum Pemrograman Mobile.

Rencana pengembangan berikutnya mencakup:

- Penyempurnaan filter dan pengurutan endpoint kegiatan.
- Pengelolaan migrasi database lanjutan.
- Pengembangan endpoint laporan harian dan laporan rentang.
- Pengembangan lapisan layanan laporan pada Flutter.
- Pengujian komunikasi API menggunakan unit test dan MockClient.
- Integrasi layanan backend dengan antarmuka aplikasi mobile.

## 14. Kesimpulan

TabungKu Cloud merupakan project pengembangan aplikasi mobile dan backend yang menerapkan pemisahan tanggung jawab antara aplikasi Flutter dan layanan REST API.

Pada Pertemuan 9, pengembangan backend telah mencakup implementasi FastAPI, SQLAlchemy, Pydantic, Alembic, MySQL, serta endpoint CRUD kegiatan.

Melalui project ini, mahasiswa mempelajari proses pembangunan REST API, pengelolaan database, validasi data, migrasi skema, dan pengujian endpoint menggunakan Swagger UI sebagai dasar pengembangan aplikasi mobile yang terhubung dengan backend.

---

**Project:** TabungKu Cloud  
**Mata Kuliah:** Pemrograman Mobile  
**Praktikum:** Pertemuan 9  
**Fokus:** REST API CRUD dengan FastAPI, SQLAlchemy, dan Alembic
