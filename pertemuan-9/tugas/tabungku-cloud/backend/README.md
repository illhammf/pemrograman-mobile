# TabungKu Cloud - Backend API

Backend **TabungKu Cloud** merupakan layanan REST API yang dikembangkan menggunakan Python dan FastAPI. Backend ini berfungsi sebagai penghubung antara aplikasi mobile Flutter dengan database MySQL.

Pada praktikum Pemrograman Mobile Pertemuan 8, backend dikembangkan untuk menyediakan endpoint pemeriksaan kesehatan server (*health check*), memeriksa koneksi database, serta memberikan informasi kondisi layanan kepada aplikasi mobile.

Backend berjalan pada port `8000` dan menggunakan SQLAlchemy sebagai library untuk berkomunikasi dengan database MySQL.

## 📌 Daftar Isi

- [Tentang Backend](#-tentang-backend)
- [Fitur Utama](#-fitur-utama)
- [Teknologi yang Digunakan](#-teknologi-yang-digunakan)
- [Struktur Folder](#-struktur-folder)
- [Penjelasan Setiap File](#-penjelasan-setiap-file)
- [Arsitektur Backend](#-arsitektur-backend)
- [Alur Kerja Aplikasi](#-alur-kerja-aplikasi)
- [Endpoint API](#-endpoint-api)
- [Format Respons API](#-format-respons-api)
- [Konfigurasi Database](#-konfigurasi-database)
- [Dockerfile](#-dockerfile)
- [Persiapan Lingkungan](#-persiapan-lingkungan)
- [Menjalankan Backend](#-menjalankan-backend)
- [Pengujian API](#-pengujian-api)
- [Troubleshooting](#-troubleshooting)
- [Bagian dari Proyek](#-bagian-dari-proyek)

## 📖 Tentang Backend

Backend TabungKu Cloud dibuat menggunakan FastAPI untuk menyediakan layanan komunikasi antara aplikasi Flutter dan database MySQL.

Fokus utama backend pada praktikum ini adalah pemeriksaan kondisi layanan melalui endpoint `/health`.

Pemeriksaan dilakukan dengan dua bagian:

1. **API Server:** Memastikan layanan FastAPI dapat menerima dan memproses permintaan.
2. **Database:** Memastikan backend dapat membuka koneksi ke MySQL dan menjalankan perintah SQL.

Pemeriksaan database dilakukan langsung melalui backend. Aplikasi mobile tidak berkomunikasi langsung dengan MySQL.

Dengan pendekatan ini, aplikasi dapat mengetahui apakah gangguan berasal dari koneksi server atau dari database.

## ✨ Fitur Utama

### 1. REST API

Menyediakan endpoint yang dapat diakses oleh aplikasi Flutter menggunakan protokol HTTP.

### 2. Health Check

Menyediakan endpoint `/health` untuk memeriksa kondisi backend dan database MySQL.

### 3. Database Connection Check

Menggunakan SQLAlchemy untuk membuka koneksi ke MySQL dan menjalankan query pemeriksaan versi database.

### 4. Error Handling

Menggunakan penanganan kesalahan untuk membedakan kondisi database normal dan bermasalah.

- HTTP 200: Pemeriksaan berhasil.
- HTTP 503: Layanan belum dapat memenuhi permintaan karena database mengalami gangguan.

### 5. API Documentation

Menyediakan dokumentasi API otomatis melalui Swagger UI yang dapat diakses pada `/docs`.

## 🛠️ Teknologi yang Digunakan

| Teknologi | Kegunaan |
|---|---|
| Python 3.12 | Bahasa pemrograman backend |
| FastAPI | Framework REST API |
| Uvicorn | ASGI server untuk menjalankan FastAPI |
| Pydantic Settings | Membaca konfigurasi dari environment variable |
| SQLAlchemy | Mengelola koneksi dan eksekusi SQL |
| PyMySQL | Driver komunikasi Python dengan MySQL |
| Cryptography | Dependensi kriptografi yang digunakan oleh lingkungan Python |
| MySQL 8.4 | Sistem manajemen database |
| Docker | Menjalankan backend dalam container |

## 📁 Struktur Folder

Struktur direktori backend:

```text
backend/
├── app/
│   ├── __init__.py
│   ├── config.py
│   ├── database.py
│   └── main.py
├── .dockerignore
├── Dockerfile
├── requirements.txt
└── README.md
```

### Penjelasan Struktur

| File/Folder | Fungsi |
|---|---|
| `app/` | Menyimpan kode utama backend |
| `app/__init__.py` | Menandai direktori `app` sebagai Python package |
| `app/config.py` | Mengelola konfigurasi aplikasi dan database |
| `app/database.py` | Membuat SQLAlchemy engine untuk koneksi database |
| `app/main.py` | Mendefinisikan aplikasi FastAPI dan endpoint API |
| `.dockerignore` | Menentukan file yang tidak perlu dikirim ke Docker build context |
| `Dockerfile` | Instruksi untuk membangun image backend |
| `requirements.txt` | Daftar dependensi Python |
| `README.md` | Dokumentasi backend |

## 🧩 Penjelasan Setiap File

### 1. `app/__init__.py`

File ini digunakan untuk menandai direktori `app` sebagai Python package.

Dengan adanya file tersebut, modul di dalam direktori `app` dapat diorganisasikan dan diimpor menggunakan struktur package Python.

File ini sengaja dibiarkan kosong karena tidak membutuhkan konfigurasi tambahan.

### 2. `app/config.py`

File ini bertanggung jawab mengelola konfigurasi aplikasi, terutama alamat koneksi database.

Kode:

```python
from pydantic_settings import BaseSettings


class Settings(BaseSettings):
    """Konfigurasi dibaca dari environment variable."""

    database_url: str = (
        "mysql+pymysql://tabungku:rahasia_tabungku@localhost:3307/tabungku"
    )


settings = Settings()
```

**Penjelasan kode:**

- `BaseSettings`: Class dari Pydantic Settings untuk membaca konfigurasi aplikasi dari environment variable.
- `class Settings`: Mendefinisikan kumpulan pengaturan yang dibutuhkan backend.
- `database_url`: Menyimpan alamat koneksi database MySQL.
- `mysql+pymysql`: Menentukan bahwa SQLAlchemy menggunakan MySQL melalui driver PyMySQL.
- `tabungku:rahasia_tabungku`: Username dan password pada konfigurasi default.
- `localhost:3307`: Host dan port database untuk koneksi dari lingkungan host komputer.
- `/tabungku`: Nama database yang digunakan.
- `settings = Settings()`: Membuat objek konfigurasi agar dapat digunakan oleh file lain.

**Catatan:** Pydantic Settings secara otomatis dapat membaca environment variable `DATABASE_URL` untuk field `database_url`. Jika variabel tersebut tersedia, nilainya digunakan sebagai konfigurasi.

Nilai koneksi yang ditulis langsung di kode merupakan nilai default, bukan tempat menyimpan kredensial produksi. Untuk lingkungan Docker, gunakan konfigurasi dari `.env` melalui Docker Compose. Jangan membagikan password database atau memasukkannya ke dokumentasi publik.

### 3. `app/database.py`

File ini digunakan untuk membuat koneksi database menggunakan SQLAlchemy.

Kode:

```python
from sqlalchemy import create_engine

from .config import settings


# Memeriksa koneksi sebelum digunakan.
engine = create_engine(
    settings.database_url,
    pool_pre_ping=True,
)
```

**Penjelasan kode:**

- `create_engine`: Fungsi SQLAlchemy untuk membuat engine yang mengatur komunikasi dengan database.
- `settings`: Mengambil konfigurasi database dari `config.py`.
- `settings.database_url`: Memberikan alamat koneksi database kepada SQLAlchemy.
- `pool_pre_ping=True`: Mengaktifkan pemeriksaan koneksi sebelum koneksi yang tersimpan dalam connection pool digunakan.

**Apa itu Engine?**

Engine merupakan komponen SQLAlchemy yang mengatur bagaimana aplikasi memperoleh dan menggunakan koneksi database.

Engine bukan database itu sendiri. Engine menjadi penghubung antara kode Python dengan database MySQL.

**Mengapa menggunakan `pool_pre_ping`?**

Koneksi database dapat terputus karena berbagai kondisi, misalnya server MySQL dihentikan atau koneksi yang tersimpan sudah tidak aktif.

Dengan `pool_pre_ping=True`, SQLAlchemy memeriksa koneksi sebelum menggunakannya sehingga koneksi yang sudah tidak valid dapat diketahui lebih awal.

### 4. `app/main.py`

File ini merupakan bagian utama backend karena berisi inisialisasi FastAPI, endpoint, proses pemeriksaan database, dan penanganan kesalahan.

#### A. Import Library

```python
from datetime import datetime

from fastapi import FastAPI, HTTPException
from sqlalchemy import text
from sqlalchemy.exc import SQLAlchemyError

from .database import engine
```

Penjelasan:

| Import | Fungsi |
|---|---|
| `datetime` | Mengambil waktu dari sistem server |
| `FastAPI` | Membuat aplikasi API |
| `HTTPException` | Menghasilkan respons HTTP ketika terjadi kesalahan |
| `text` | Membuat pernyataan SQL tekstual |
| `SQLAlchemyError` | Menangani kesalahan yang berasal dari SQLAlchemy |
| `engine` | Mengakses engine database yang dibuat di `database.py` |

#### B. Inisialisasi FastAPI

```python
app = FastAPI(
    title="TabungKu API",
    version="0.1.0",
)
```

Kode tersebut membuat instance aplikasi FastAPI.

- `app`: Objek utama aplikasi yang digunakan Uvicorn.
- `title`: Nama API yang ditampilkan pada dokumentasi Swagger.
- `version`: Versi aplikasi API.

Informasi tersebut juga digunakan oleh dokumentasi otomatis FastAPI.

#### C. Endpoint Beranda

```python
@app.get("/")
def beranda():
    return {
        "pesan": "Selamat datang di TabungKu API. Dokumentasi: /docs"
    }
```

Penjelasan:

- `@app.get("/")`: Membuat endpoint dengan metode HTTP GET pada alamat `/`.
- `def beranda()`: Fungsi yang dijalankan ketika endpoint diakses.
- `return`: Mengembalikan data dalam bentuk dictionary Python yang kemudian dikonversi menjadi JSON oleh FastAPI.

Endpoint ini berfungsi sebagai halaman informasi sederhana untuk menunjukkan bahwa API tersedia.

Contoh akses:

```text
http://localhost:8000/
```

Contoh respons:

```json
{
  "pesan": "Selamat datang di TabungKu API. Dokumentasi: /docs"
}
```

#### D. Endpoint Health Check

Bagian ini merupakan fungsi utama backend pada praktikum.

```python
@app.get("/health")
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
```

**Penjelasan setiap bagian:**

1. `@app.get("/health")`

   Membuat endpoint GET dengan alamat `/health`. Endpoint ini digunakan untuk memeriksa kondisi layanan backend.

2. `datetime.now()`

   Mengambil waktu saat pemeriksaan dilakukan berdasarkan waktu sistem server.

3. `.isoformat(timespec="seconds")`

   Mengubah waktu menjadi format ISO 8601 dengan ketelitian sampai detik.

4. `try`

   Menandai blok kode yang akan dijalankan selama pemeriksaan database.

5. `engine.connect()`

   Membuka koneksi ke database menggunakan SQLAlchemy.

6. `with`

   Mengelola koneksi sehingga koneksi akan ditutup kembali setelah blok selesai dijalankan.

7. `text("SELECT VERSION()")`

   Menyiapkan perintah SQL untuk mengambil informasi versi MySQL.

8. `koneksi.execute()`

   Menjalankan perintah SQL pada database.

9. `hasil.scalar_one()`

   Mengambil satu nilai hasil query. Pada pemeriksaan ini, nilainya merupakan versi MySQL.

10. `return`

    Mengembalikan informasi bahwa API dan database berhasil diperiksa.

11. `except SQLAlchemyError`

    Menangkap kesalahan yang berasal dari SQLAlchemy, misalnya ketika koneksi database gagal.

12. `HTTPException(status_code=503)`

    Menghasilkan respons HTTP 503 ketika database tidak dapat diakses.

13. `detail`

    Mengirim informasi status, waktu pemeriksaan, kondisi database, dan detail kesalahan.

14. `from error`

    Mempertahankan hubungan antara exception HTTP yang dilempar dengan kesalahan SQLAlchemy yang menjadi penyebabnya.

**Mengapa menggunakan `SELECT VERSION()`?**

Query tersebut digunakan untuk memastikan bahwa backend tidak hanya berhasil membuka koneksi, tetapi juga dapat menjalankan perintah SQL dan menerima hasil dari MySQL.

Dengan demikian, pemeriksaan database tidak hanya mengandalkan keberadaan container.

### 5. `requirements.txt`

File ini berisi daftar library Python yang diperlukan oleh backend.

Isi:

```text
fastapi==0.142.2
uvicorn[standard]==0.54.0
pydantic-settings==2.15.0
SQLAlchemy==2.1.3
PyMySQL==1.2.3
cryptography==50.0.2
```

Penjelasan:

| Dependensi | Fungsi |
|---|---|
| `fastapi` | Framework untuk membangun REST API |
| `uvicorn[standard]` | Menjalankan aplikasi FastAPI sebagai ASGI server |
| `pydantic-settings` | Mengelola konfigurasi melalui environment variable |
| `SQLAlchemy` | Mengatur koneksi dan eksekusi query database |
| `PyMySQL` | Driver Python untuk MySQL |
| `cryptography` | Library kriptografi yang menjadi dependensi lingkungan |

Tanda `==` digunakan untuk menetapkan versi tertentu sehingga lingkungan pengembangan lebih konsisten.

### 6. `.dockerignore`

File ini menentukan file dan direktori yang tidak perlu dimasukkan ke Docker build context.

Isi:

```text
__pycache__/
*.pyc
.venv/
venv/
.env
.git/
```

Penjelasan:

| Pola | Fungsi |
|---|---|
| `__pycache__/` | Mengabaikan cache Python |
| `*.pyc` | Mengabaikan file bytecode Python |
| `.venv/` | Mengabaikan virtual environment |
| `venv/` | Mengabaikan virtual environment alternatif |
| `.env` | Mengabaikan file konfigurasi rahasia |
| `.git/` | Mengabaikan metadata Git |

Dengan `.dockerignore`, proses build menjadi lebih efisien dan file yang tidak diperlukan tidak ikut dikirim ke Docker build context.

## 🏗️ Arsitektur Backend

Secara umum, arsitektur TabungKu Cloud terdiri dari tiga komponen utama:

```text
┌─────────────────────────────┐
│       Flutter Mobile        │
│                             │
│  Menampilkan status server   │
└──────────────┬──────────────┘
               │
               │ HTTP GET /health
               ▼
┌─────────────────────────────┐
│        FastAPI Backend      │
│                             │
│  main.py                    │
│  config.py                  │
│  database.py                │
└──────────────┬──────────────┘
               │
               │ SQLAlchemy
               │ SELECT VERSION()
               ▼
┌─────────────────────────────┐
│          MySQL 8.4          │
│                             │
│       Database TabungKu     │
└─────────────────────────────┘
```

**Penjelasan arsitektur:**

1. Flutter mengirim permintaan HTTP ke backend.
2. FastAPI menerima permintaan melalui endpoint `/health`.
3. Backend mencoba membuka koneksi database.
4. SQLAlchemy menjalankan query pemeriksaan.
5. MySQL mengembalikan informasi versi database jika berhasil.
6. FastAPI mengirimkan respons JSON kepada Flutter.
7. Flutter menampilkan hasil pemeriksaan kepada pengguna.

Aplikasi Flutter tidak mengakses database MySQL secara langsung. Seluruh komunikasi database dilakukan melalui backend.

## 🔄 Alur Kerja Aplikasi

Berikut urutan proses ketika aplikasi melakukan pemeriksaan status server:

1. Pengguna membuka halaman Status Server pada aplikasi Flutter.
2. Flutter mengirim HTTP GET ke endpoint `/health`.
3. FastAPI menerima permintaan.
4. Backend mengambil waktu server.
5. SQLAlchemy mencoba membuka koneksi MySQL.
6. Backend menjalankan query `SELECT VERSION()`.
7. Jika query berhasil, backend mengembalikan HTTP 200.
8. Jika terjadi kesalahan database, backend mengembalikan HTTP 503.
9. Flutter membaca respons dan memperbarui tampilan status API serta database.

Dengan alur tersebut, aplikasi dapat menampilkan status API dan database secara terpisah.

## 🌐 Endpoint API

Backend menyediakan dua endpoint utama.

| Metode | Endpoint | Fungsi |
|---|---|---|
| GET | `/` | Menampilkan informasi beranda API |
| GET | `/health` | Memeriksa kondisi API dan database |

### 1. Endpoint Beranda

```http
GET /
```

Digunakan untuk memastikan endpoint utama API dapat diakses.

### 2. Endpoint Health Check

```http
GET /health
```

Digunakan untuk memeriksa kondisi backend dan database MySQL.

Endpoint ini mengembalikan informasi status API, waktu server, status database, dan versi MySQL apabila koneksi berhasil.

## 📦 Format Respons API

### Kondisi Berhasil — HTTP 200

Ketika koneksi database berhasil dan query dapat dijalankan, backend memberikan respons seperti berikut:

```json
{
  "status": "ok",
  "waktu_server": "2026-11-16T20:00:00",
  "database": "connected",
  "mysql_version": "8.4.13"
}
```

Penjelasan field:

| Field | Keterangan |
|---|---|
| `status` | Status pemeriksaan backend |
| `waktu_server` | Waktu ketika pemeriksaan dilakukan |
| `database` | Status koneksi database |
| `mysql_version` | Versi MySQL yang berhasil diperoleh |

### Kondisi Database Bermasalah — HTTP 503

Ketika backend tidak dapat mengakses MySQL, respons yang diberikan berbentuk:

```json
{
  "detail": {
    "status": "error",
    "waktu_server": "2026-11-16T20:00:00",
    "database": "error",
    "detail": "Informasi kesalahan koneksi database"
  }
}
```

Penjelasan:

| Field | Keterangan |
|---|---|
| `detail` | Pembungkus informasi kesalahan HTTP dari FastAPI |
| `status` | Menunjukkan pemeriksaan mengalami kesalahan |
| `waktu_server` | Waktu ketika pemeriksaan dilakukan |
| `database` | Menunjukkan database mengalami masalah |
| `detail` | Informasi kesalahan dari SQLAlchemy |

**Mengapa HTTP 503?**

HTTP 503 (*Service Unavailable*) menunjukkan bahwa layanan belum dapat memenuhi permintaan untuk sementara waktu.

Pada implementasi ini, API masih dapat menerima dan memproses permintaan, tetapi pemeriksaan database gagal. Oleh karena itu, aplikasi dapat membedakan gangguan database dari gangguan koneksi API.

## 🗄️ Konfigurasi Database

Backend menggunakan MySQL 8.4 sebagai sistem manajemen database.

Koneksi database dikelola melalui SQLAlchemy dan driver PyMySQL.

Format alamat koneksi:

```text
mysql+pymysql://USERNAME:PASSWORD@HOST:PORT/NAMA_DATABASE
```

Contoh konfigurasi pada lingkungan host komputer:

```text
mysql+pymysql://tabungku:YOUR_PASSWORD@127.0.0.1:3307/tabungku
```

Contoh konfigurasi pada lingkungan Docker Compose:

```text
mysql+pymysql://tabungku:YOUR_PASSWORD@mysql:3306/tabungku
```

Perbedaan alamat tersebut terjadi karena:

- `127.0.0.1:3307` digunakan ketika backend berjalan langsung di komputer host.
- `mysql:3306` digunakan ketika backend berjalan di dalam jaringan Docker Compose dan mengakses service MySQL berdasarkan nama servicenya.

Konfigurasi database dapat diberikan melalui environment variable `DATABASE_URL`.

**Penting:** Jangan menyimpan password asli di README, repository publik, atau file konfigurasi yang ikut di-commit.

## 🐳 Dockerfile

Dockerfile digunakan untuk membangun image backend agar aplikasi dapat dijalankan dalam container Docker.

Isi Dockerfile:

```dockerfile
FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /code

# Pasang dependensi terlebih dahulu.
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Salin kode backend.
COPY . .

EXPOSE 8000

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000", "--reload"]
```

**Penjelasan setiap instruksi:**

| Instruksi | Fungsi |
|---|---|
| `FROM python:3.12-slim` | Menggunakan image dasar Python 3.12 versi slim |
| `ENV PYTHONDONTWRITEBYTECODE=1` | Mencegah Python membuat file bytecode `.pyc` |
| `ENV PYTHONUNBUFFERED=1` | Membuat output Python dikirim tanpa menunggu buffer |
| `WORKDIR /code` | Menetapkan direktori kerja di dalam container |
| `COPY requirements.txt .` | Menyalin daftar dependensi ke container |
| `RUN pip install ...` | Menginstal seluruh dependensi Python |
| `COPY . .` | Menyalin kode backend ke container |
| `EXPOSE 8000` | Mendokumentasikan port yang digunakan aplikasi |
| `CMD [...]` | Menentukan perintah untuk menjalankan Uvicorn |

**Mengapa dependensi disalin lebih dahulu?**

Docker dapat memanfaatkan cache build. Jika kode aplikasi berubah tetapi `requirements.txt` tidak berubah, tahap instalasi dependensi dapat menggunakan cache sehingga proses build lebih efisien.

**Mengapa menggunakan `0.0.0.0`?**

Alamat `0.0.0.0` memungkinkan Uvicorn menerima koneksi melalui antarmuka jaringan container, sehingga port backend dapat diakses melalui pemetaan port Docker.

**Apa fungsi `--reload`?**

Opsi tersebut mengaktifkan pemantauan perubahan kode agar server dapat dimulai ulang secara otomatis ketika file aplikasi berubah. Opsi ini cocok untuk pengembangan, bukan konfigurasi produksi.

## ⚙️ Persiapan Lingkungan

Sebelum menjalankan backend secara mandiri, pastikan sudah tersedia:

- Python 3.12.
- pip.
- Docker dan Docker Compose untuk menjalankan seluruh layanan.
- MySQL 8.4 jika backend dijalankan tanpa Docker.

Periksa versi Python:

```bash
python3 --version
```

Periksa pip:

```bash
pip --version
```

## ▶️ Menjalankan Backend

Terdapat dua cara menjalankan backend, yaitu menggunakan Docker Compose atau menjalankannya secara langsung melalui Python.

### 1. Menjalankan Menggunakan Docker Compose

Cara ini merupakan metode utama yang digunakan pada proyek TabungKu Cloud.

Masuk ke direktori utama proyek:

```bash
cd tabungku-cloud
```

Bangun dan jalankan seluruh layanan:

```bash
docker compose up -d --build
```

Periksa kondisi container:

```bash
docker compose ps
```

Periksa log backend:

```bash
docker compose logs api
```

Jika backend berjalan normal, layanan API dapat diakses melalui:

```text
http://localhost:8000
```

### 2. Menjalankan Backend Secara Langsung

Cara ini digunakan apabila ingin menjalankan backend tanpa membangun container API.

Masuk ke direktori backend:

```bash
cd backend
```

Buat virtual environment:

```bash
python3 -m venv .venv
```

Aktifkan virtual environment pada Linux atau WSL:

```bash
source .venv/bin/activate
```

Instal dependensi:

```bash
pip install -r requirements.txt
```

Siapkan environment variable `DATABASE_URL` dengan alamat MySQL yang dapat dijangkau dari host komputer.

Contoh untuk lingkungan host:

```bash
export DATABASE_URL="mysql+pymysql://tabungku:YOUR_PASSWORD@127.0.0.1:3307/tabungku"
```

Jalankan backend:

```bash
uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
```

**Catatan:** Pastikan MySQL sudah berjalan dan alamat koneksi database sesuai dengan lingkungan yang digunakan.

## 🧪 Pengujian API

Setelah backend berjalan, lakukan pemeriksaan berikut.

### 1. Membuka Swagger UI

Akses:

```text
http://localhost:8000/docs
```

Swagger UI menyediakan dokumentasi API interaktif yang dibuat otomatis oleh FastAPI.

Melalui halaman tersebut, pengguna dapat melihat endpoint yang tersedia dan mencoba mengirim permintaan HTTP.

### 2. Menguji Endpoint Beranda

Jalankan:

```bash
curl http://localhost:8000/
```

Pastikan respons JSON informasi beranda muncul.

### 3. Menguji Health Check

Jalankan:

```bash
curl -i http://localhost:8000/health
```

Jika API dan database terhubung, respons HTTP yang diharapkan adalah:

```text
HTTP/1.1 200 OK
```

Jika database tidak dapat diakses, respons yang diharapkan adalah:

```text
HTTP/1.1 503 Service Unavailable
```

### 4. Menguji Ketika Database Dihentikan

Dari direktori utama proyek:

```bash
docker compose stop mysql
```

Kemudian periksa endpoint:

```bash
curl -i http://localhost:8000/health
```

API seharusnya masih dapat diakses, tetapi pemeriksaan database menghasilkan HTTP 503.

### 5. Mengaktifkan Kembali Database

Jalankan:

```bash
docker compose start mysql
```

Periksa kondisi container:

```bash
docker compose ps
```

Tunggu sampai MySQL kembali dalam kondisi `healthy`, kemudian jalankan kembali:

```bash
curl -i http://localhost:8000/health
```

Respons yang diharapkan kembali menjadi HTTP 200.

## 🔧 Troubleshooting

### 1. Backend Tidak Dapat Dijalankan

Periksa log backend:

```bash
docker compose logs api
```

Pastikan image berhasil dibangun dan dependensi telah terinstal.

### 2. Koneksi Database Gagal

Periksa status MySQL:

```bash
docker compose ps
```

Periksa log database:

```bash
docker compose logs mysql
```

Pastikan konfigurasi `DATABASE_URL`, username, password, nama database, dan alamat host sudah benar.

### 3. Endpoint Menghasilkan HTTP 503

Periksa apakah MySQL sedang berjalan dan sudah dalam kondisi sehat.

```bash
docker compose ps
```

Jika MySQL berhenti:

```bash
docker compose start mysql
```

Tunggu sampai proses pemulihan selesai.

### 4. Port 8000 Sudah Digunakan

Periksa apakah ada proses lain yang menggunakan port 8000.

Pastikan tidak ada layanan lain yang bertabrakan dengan port backend.

### 5. Perubahan Kode Tidak Terlihat

Periksa log backend:

```bash
docker compose logs -f api
```

Jika diperlukan, bangun ulang image:

```bash
docker compose up -d --build api
```

## 📂 Bagian dari Proyek

Backend ini merupakan salah satu komponen dari proyek praktikum **TabungKu Cloud**.

Dokumentasi komponen lainnya:

- **Mobile Application:** `../mobile/README.md`
- **Dokumentasi Utama TabungKu Cloud:** `../README.md`

Dokumentasi keseluruhan praktikum tersedia pada direktori induk.

---

**TabungKu Cloud — Backend API**  
Dikembangkan menggunakan Python, FastAPI, SQLAlchemy, dan MySQL sebagai bagian dari Praktikum Pemrograman Mobile Pertemuan 8.