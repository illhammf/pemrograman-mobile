# Backend — TabungKu Cloud

**TabungKu Cloud** merupakan aplikasi pengelolaan kegiatan dan keuangan yang dikembangkan menggunakan FastAPI sebagai backend REST API, SQLAlchemy sebagai ORM, Pydantic untuk validasi data, Alembic untuk migrasi database, dan MySQL sebagai sistem penyimpanan data.

Dokumentasi ini menjelaskan implementasi backend pada Praktikum Pemrograman Mobile Pertemuan 9, mulai dari struktur project, konfigurasi database, model, validasi, migrasi, endpoint CRUD, hingga hasil pengujian API menggunakan Swagger UI.

## 1. Tujuan Pengembangan

Pengembangan backend pada pertemuan ini bertujuan untuk:

- Mengimplementasikan REST API menggunakan FastAPI.
- Menghubungkan aplikasi dengan database MySQL menggunakan SQLAlchemy.
- Mengelola perubahan struktur database menggunakan Alembic.
- Menerapkan validasi data menggunakan Pydantic.
- Mengimplementasikan operasi CRUD pada resource kegiatan.
- Menambahkan filter, pencarian, dan pagination pada endpoint daftar kegiatan.
- Menguji seluruh endpoint menggunakan Swagger UI.

## 2. Teknologi yang Digunakan

| Teknologi | Kegunaan |
|---|---|
| Python | Bahasa pemrograman backend |
| FastAPI | Framework REST API |
| SQLAlchemy 2 | Object Relational Mapper (ORM) |
| Pydantic | Validasi dan serialisasi data |
| Alembic | Database migration |
| MySQL 8.4 | Database relasional |
| Uvicorn | ASGI server |
| Docker | Containerization |
| Swagger UI | Dokumentasi dan pengujian API |
| Adminer | Pengelolaan database melalui antarmuka web |

## 3. Struktur Folder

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
│   ├── __init__.py
│   ├── config.py
│   ├── database.py
│   ├── main.py
│   ├── models.py
│   └── schemas.py
│
├── screenshots-per9/
│   ├── Pengujian 1 — POST kegiatan pengeluaran.png
│   ├── Pengujian 2 — POST pemasukan dengan kategori Makan.png
│   ├── Pengujian 3 — POST dengan judul berisi spasi.png
│   ├── Pengujian 4 — POST pengeluaran dengan kategori tidak valid.png
│   ├── Pengujian 5 — PATCH mengubah status selesai.png
│   ├── Pengujian 6 — PATCH nominal tidak valid.png
│   ├── Pengujian 7 — GET daftar kegiatan dengan filter dan pagination.png
│   ├── Pengujian 8 — DELETE kegiatan.png
│   └── Pengujian 9 — Verifikasi DELETE berhasil sepenuhnya.png
│
├── .dockerignore
├── alembic.ini
├── Dockerfile
├── requirements.txt
└── start.sh
```

### Penjelasan Komponen

| File/Folder | Keterangan |
|---|---|
| `app/main.py` | Entry point aplikasi FastAPI |
| `app/config.py` | Konfigurasi aplikasi |
| `app/database.py` | Koneksi database dan session SQLAlchemy |
| `app/models.py` | Definisi model database |
| `app/schemas.py` | Skema validasi Pydantic |
| `app/routers/health.py` | Endpoint pemeriksaan kesehatan API |
| `app/routers/kegiatan.py` | Endpoint CRUD kegiatan |
| `alembic/` | Konfigurasi dan riwayat migrasi |
| `screenshots-per9/` | Bukti dokumentasi pengujian API |
| `requirements.txt` | Dependensi Python |
| `Dockerfile` | Konfigurasi container backend |
| `start.sh` | Script startup dan migrasi database |

## 4. Konfigurasi Database

Backend menggunakan MySQL sebagai database utama dan SQLAlchemy sebagai ORM.

Konfigurasi koneksi database dikelola melalui file `.env` pada direktori utama project.

Contoh konfigurasi:

```env
DB_HOST=mysql
DB_PORT=3306
DB_NAME=tabungku
DB_USER=tabungku
DB_PASSWORD=password
```

Sesuaikan nilai konfigurasi dengan environment project.

Pada `app/database.py`, koneksi database dikelola menggunakan SQLAlchemy. Komponen utamanya meliputi:

- `engine`: Membuat koneksi ke database.
- `SessionLocal`: Membuat session untuk interaksi dengan database.
- `Base`: Dasar deklarasi model ORM.
- `get_db`: Dependency untuk menyediakan session database pada setiap request.

## 5. Model Database

Model utama yang digunakan adalah `Kegiatan`.

Tabel ini menyimpan informasi kegiatan, baik aktivitas biasa maupun aktivitas yang berkaitan dengan pemasukan dan pengeluaran.

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| id | Integer | Primary key |
| judul | VARCHAR | Nama kegiatan |
| tanggal | DATE | Tanggal kegiatan |
| selesai | BOOLEAN | Status penyelesaian |
| tipe | ENUM | Jenis kegiatan |
| nominal | Integer | Nominal transaksi |
| kategori | VARCHAR | Kategori kegiatan |
| created_at | DATETIME | Waktu pembuatan |
| updated_at | DATETIME | Waktu pembaruan |

### Jenis Kegiatan

| Tipe | Keterangan |
|---|---|
| `tanpa` | Kegiatan biasa |
| `pemasukan` | Kegiatan yang menghasilkan pemasukan |
| `pengeluaran` | Kegiatan yang menghasilkan pengeluaran |

Model didefinisikan menggunakan SQLAlchemy ORM dengan pendekatan declarative mapping.

## 6. Validasi Data Menggunakan Pydantic

Pydantic digunakan untuk memastikan data yang diterima API sesuai dengan aturan yang ditentukan.

Skema yang digunakan:

| Skema | Fungsi |
|---|---|
| `KegiatanInput` | Validasi data untuk POST dan PUT |
| `KegiatanPatch` | Validasi perubahan data parsial |
| `KegiatanOut` | Format respons data kegiatan |

### Aturan Validasi

1. Judul kegiatan tidak boleh kosong atau hanya berisi spasi.
2. Judul kegiatan memiliki batas maksimal karakter sesuai skema.
3. Nominal tidak boleh negatif.
4. Nominal pemasukan dan pengeluaran wajib lebih dari nol.
5. Kategori pemasukan dinormalisasi menjadi `-`.
6. Kategori pengeluaran harus berupa salah satu dari:
   - Makan
   - Transport
   - Belajar
   - Hiburan
   - Lainnya
7. Kegiatan bertipe `tanpa` tidak memerlukan nominal transaksi.

Apabila data tidak memenuhi aturan validasi, API memberikan respons HTTP `422 Unprocessable Entity`.

### Validasi PATCH

Endpoint PATCH menggunakan pendekatan partial update. Data lama digabungkan dengan perubahan yang dikirim, kemudian divalidasi kembali menggunakan skema `KegiatanInput`.

Dengan demikian, perubahan sebagian data tetap mengikuti aturan bisnis yang sama dengan proses penambahan dan penggantian data.

## 7. Migrasi Database Menggunakan Alembic

Alembic digunakan untuk mengelola perubahan struktur database.

Migrasi awal project menggunakan file:

```text
alembic/versions/0001_buat_tabel_kegiatan.py
```

Migrasi tersebut digunakan untuk membuat tabel kegiatan beserta struktur kolom dan indeks yang diperlukan.

Beberapa perintah yang digunakan:

```bash
# Memeriksa revisi aktif
docker compose exec api alembic current

# Menjalankan migrasi
docker compose exec api alembic upgrade head

# Memeriksa kesesuaian model dengan database
docker compose exec api alembic check
```

Script `start.sh` menjalankan migrasi sebelum server Uvicorn dimulai sehingga struktur database dipersiapkan terlebih dahulu.

## 8. Dokumentasi Endpoint API

### Health Check

| Method | Endpoint | Keterangan |
|---|---|---|
| GET | `/health` | Memeriksa status API dan koneksi database |

### Kegiatan

| Method | Endpoint | Keterangan | HTTP Sukses |
|---|---|---|---|
| GET | `/kegiatan` | Mengambil daftar kegiatan | 200 |
| POST | `/kegiatan` | Menambahkan kegiatan | 201 |
| GET | `/kegiatan/{kegiatan_id}` | Mengambil detail kegiatan | 200 |
| PUT | `/kegiatan/{kegiatan_id}` | Mengganti seluruh data kegiatan | 200 |
| PATCH | `/kegiatan/{kegiatan_id}` | Mengubah sebagian data kegiatan | 200 |
| DELETE | `/kegiatan/{kegiatan_id}` | Menghapus kegiatan | 204 |

### Parameter GET `/kegiatan`

Endpoint daftar kegiatan mendukung parameter:

| Parameter | Tipe | Keterangan |
|---|---|---|
| tanggal | Date | Filter tanggal kegiatan |
| tipe | Enum | Filter jenis kegiatan |
| q | String | Pencarian berdasarkan judul |
| limit | Integer | Jumlah maksimal data yang ditampilkan |
| offset | Integer | Posisi awal pengambilan data |

Nilai default `limit` adalah 50 dengan batas maksimal 200.

Selain itu, endpoint mengembalikan header `X-Total-Count` untuk menunjukkan jumlah data yang sesuai dengan filter sebelum pagination diterapkan.

## 9. Menjalankan Backend

Pastikan Docker sudah berjalan, kemudian buka terminal pada direktori utama project `tabungku-cloud`.

Jalankan perintah:

```bash
# Build dan menjalankan seluruh layanan
docker compose up -d --build

# Memeriksa status container
docker compose ps

# Melihat log backend
docker compose logs -f api
```

### Alamat Layanan

| Layanan | URL |
|---|---|
| FastAPI | http://localhost:8000 |
| Swagger UI | http://localhost:8000/docs |
| ReDoc | http://localhost:8000/redoc |
| Adminer | http://localhost:8081 |

Untuk menghentikan layanan:

```bash
docker compose down
```

## 10. Pengujian API Menggunakan Swagger UI

Pengujian dilakukan melalui Swagger UI yang disediakan oleh FastAPI.

Alamat akses:

```text
http://localhost:8000/docs
```

Pengujian difokuskan pada proses CRUD, validasi input, filter tanggal, serta pagination.

### Pengujian 1 — POST Kegiatan Pengeluaran

Menguji penambahan kegiatan dengan tipe pengeluaran.

**Hasil:** HTTP `201 Created`. Data kegiatan berhasil disimpan ke database.

![Pengujian 1 — POST kegiatan pengeluaran](screenshots-per9/Pengujian%201%20%E2%80%94%20POST%20kegiatan%20pengeluaran.png)

### Pengujian 2 — POST Pemasukan dengan Kategori Makan

Menguji penambahan kegiatan pemasukan dengan kategori yang dikirim berupa `Makan`.

**Hasil:** HTTP `201 Created`. Kategori berhasil dinormalisasi menjadi `-`.

![Pengujian 2 — POST pemasukan dengan kategori Makan](screenshots-per9/Pengujian%202%20%E2%80%94%20POST%20pemasukan%20dengan%20kategori%20Makan.png)

### Pengujian 3 — POST dengan Judul Berisi Spasi

Menguji validasi judul yang hanya berisi karakter spasi.

**Hasil:** HTTP `422 Unprocessable Entity`. API menolak data dengan pesan `judul wajib diisi`.

![Pengujian 3 — POST dengan judul berisi spasi](screenshots-per9/Pengujian%203%20%E2%80%94%20POST%20dengan%20judul%20berisi%20spasi.png)

### Pengujian 4 — POST Pengeluaran dengan Kategori Tidak Valid

Menguji pengiriman kegiatan pengeluaran menggunakan kategori `Jajan`, yang tidak termasuk kategori yang diperbolehkan.

**Hasil:** HTTP `422 Unprocessable Entity`. API menolak kategori tersebut.

![Pengujian 4 — POST pengeluaran dengan kategori tidak valid](screenshots-per9/Pengujian%204%20%E2%80%94%20POST%20pengeluaran%20dengan%20kategori%20tidak%20valid.png)

### Pengujian 5 — PATCH Mengubah Status Selesai

Menguji pembaruan sebagian data kegiatan dengan mengubah nilai `selesai` menjadi `true`.

**Hasil:** HTTP `200 OK`. Status kegiatan berhasil diperbarui tanpa mengubah atribut lainnya.

![Pengujian 5 — PATCH mengubah status selesai](screenshots-per9/Pengujian%205%20%E2%80%94%20PATCH%20mengubah%20status%20selesai.png)

### Pengujian 6 — PATCH Nominal Tidak Valid

Menguji validasi ketika nominal kegiatan pengeluaran diubah menjadi `0`.

**Hasil:** HTTP `422 Unprocessable Entity`. Perubahan ditolak karena nominal pemasukan dan pengeluaran wajib lebih dari nol.

![Pengujian 6 — PATCH nominal tidak valid](screenshots-per9/Pengujian%206%20%E2%80%94%20PATCH%20nominal%20tidak%20valid.png)

### Pengujian 7 — GET Daftar Kegiatan dengan Filter dan Pagination

Menguji pengambilan daftar kegiatan menggunakan filter tanggal dan pagination.

Parameter yang digunakan:

```text
tanggal = 2026-10-06
limit   = 1
offset  = 0
```

**Hasil:** HTTP `200 OK`. API mengembalikan satu data sesuai batas pagination dan header `X-Total-Count` menunjukkan total dua data yang cocok sebelum pagination.

![Pengujian 7 — GET daftar kegiatan dengan filter dan pagination](screenshots-per9/Pengujian%207%20%E2%80%94%20GET%20daftar%20kegiatan%20dengan%20filter%20dan%20pagination.png)

### Pengujian 8 — DELETE Kegiatan

Menguji penghapusan kegiatan menggunakan endpoint DELETE dengan ID `2`.

**Hasil:** HTTP `204 No Content`. Data berhasil dihapus.

![Pengujian 8 — DELETE kegiatan](screenshots-per9/Pengujian%208%20%E2%80%94%20DELETE%20kegiatan.png)

### Pengujian 9 — Verifikasi DELETE Berhasil Sepenuhnya

Menguji kembali data dengan ID `2` setelah proses penghapusan menggunakan endpoint GET detail.

**Hasil:** HTTP `404 Not Found` dengan pesan `Kegiatan tidak ditemukan`.

Hal ini menunjukkan bahwa data sudah tidak dapat ditemukan melalui endpoint API setelah dihapus.

![Pengujian 9 — Verifikasi DELETE berhasil sepenuhnya](screenshots-per9/Pengujian%209%20%E2%80%94%20Verifikasi%20DELETE%20berhasil%20sepenuhnya.png)

## 11. Rekapitulasi Hasil Pengujian

| No. | Skenario | HTTP Status | Hasil |
|---:|---|---|---|
| 1 | POST kegiatan pengeluaran | 201 | Berhasil |
| 2 | POST pemasukan dengan kategori Makan | 201 | Berhasil |
| 3 | POST judul berisi spasi | 422 | Validasi berhasil |
| 4 | POST kategori tidak valid | 422 | Validasi berhasil |
| 5 | PATCH status selesai | 200 | Berhasil |
| 6 | PATCH nominal tidak valid | 422 | Validasi berhasil |
| 7 | GET filter tanggal dan pagination | 200 | Berhasil |
| 8 | DELETE kegiatan | 204 | Berhasil |
| 9 | GET detail setelah DELETE | 404 | Verifikasi berhasil |

**Total: 9 pemeriksaan berhasil sesuai hasil pengujian.**

## 12. Kesimpulan

Pada Praktikum Pemrograman Mobile Pertemuan 9, backend TabungKu Cloud telah dikembangkan dengan menerapkan FastAPI, SQLAlchemy, Pydantic, Alembic, dan MySQL.

Implementasi mencakup pengelolaan koneksi database, model ORM, migrasi database, validasi data, serta operasi CRUD dengan dukungan filter dan pagination.

Berdasarkan pengujian melalui Swagger UI, seluruh sembilan pemeriksaan yang dilakukan memberikan hasil sesuai harapan. Implementasi ini menjadi dasar pengembangan komunikasi antara aplikasi Flutter dan layanan backend TabungKu Cloud.

---

**Project:** TabungKu Cloud  
**Mata Kuliah:** Pemrograman Mobile  
**Praktikum:** Pertemuan 9  
**Fokus:** Pengembangan REST API menggunakan FastAPI, SQLAlchemy, dan Alembic
