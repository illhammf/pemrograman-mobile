# TabungKu Cloud

**Aplikasi Tabungan Berbasis Flutter dengan Integrasi FastAPI dan MySQL**

TabungKu Cloud merupakan proyek praktikum Pemrograman Mobile Pertemuan 8 yang mengintegrasikan aplikasi mobile Flutter dengan backend FastAPI dan database MySQL 8.4 menggunakan Docker Compose.

Proyek ini dikembangkan untuk mempelajari komunikasi antara aplikasi mobile dan REST API, pengelolaan database, pemeriksaan kesehatan layanan (*health check*), serta penerapan lingkungan pengembangan berbasis container.

Aplikasi dapat memeriksa status koneksi API dan database secara terpisah. Dengan demikian, pengguna dapat mengetahui kondisi layanan ketika seluruh sistem berjalan normal maupun ketika database mengalami gangguan.

---

## 📌 Daftar Isi

- [1. Tentang Proyek](#-1-tentang-proyek)
- [2. Tujuan Pengembangan](#-2-tujuan-pengembangan)
- [3. Fitur Utama](#-3-fitur-utama)
- [4. Teknologi yang Digunakan](#-4-teknologi-yang-digunakan)
- [5. Arsitektur Sistem](#-5-arsitektur-sistem)
- [6. Struktur Proyek](#-6-struktur-proyek)
- [7. Komponen Proyek](#-7-komponen-proyek)
- [8. Persyaratan Sistem](#-8-persyaratan-sistem)
- [9. Konfigurasi Environment](#-9-konfigurasi-environment)
- [10. Menjalankan Proyek](#-10-menjalankan-proyek)
- [11. Mengakses Layanan](#-11-mengakses-layanan)
- [12. Pengujian Sistem](#-12-pengujian-sistem)
- [13. Perintah Docker Compose](#-13-perintah-docker-compose)
- [14. Dokumentasi Screenshot](#-14-dokumentasi-screenshot)
- [15. Troubleshooting](#-15-troubleshooting)
- [16. Dokumentasi Komponen](#-16-dokumentasi-komponen)
- [17. Informasi Pengembang](#-17-informasi-pengembang)

---

## 📖 1. Tentang Proyek

TabungKu Cloud merupakan pengembangan aplikasi mobile yang terhubung dengan layanan backend dan database melalui jaringan lokal.

Sistem terdiri dari tiga komponen utama:

1. **Mobile Application:** Aplikasi Flutter yang digunakan sebagai antarmuka pengguna.
2. **Backend API:** Layanan FastAPI yang menerima permintaan dari aplikasi mobile dan mengelola komunikasi dengan database.
3. **Database:** MySQL 8.4 yang digunakan sebagai sistem manajemen database pada lingkungan backend.

Selain ketiga komponen tersebut, proyek menggunakan Adminer sebagai antarmuka berbasis web untuk membantu pengelolaan database.

Seluruh layanan backend dijalankan menggunakan Docker Compose agar konfigurasi dan proses pengoperasian setiap layanan dapat dikelola dari satu tempat.

### Gambaran Penggunaan

Ketika pengguna membuka halaman Status Server pada aplikasi mobile, Flutter mengirimkan permintaan ke endpoint `/health`.

Backend kemudian mencoba menghubungkan diri ke MySQL dan menjalankan query pemeriksaan. Hasil pemeriksaan dikirim kembali kepada aplikasi dalam format JSON.

Aplikasi selanjutnya menampilkan status API dan database secara terpisah.

## 🎯 2. Tujuan Pengembangan

Pengembangan proyek ini bertujuan untuk:

- Memahami integrasi aplikasi Flutter dengan REST API.
- Mempelajari pembuatan backend menggunakan FastAPI.
- Mengimplementasikan komunikasi backend dengan database MySQL.
- Memahami penggunaan HTTP request dan response.
- Menerapkan pemeriksaan kesehatan server dan database.
- Memahami penggunaan HTTP status code seperti 200 dan 503.
- Menggunakan Docker Compose untuk menjalankan beberapa layanan.
- Menerapkan konfigurasi aplikasi melalui environment variable.
- Melakukan pengujian aplikasi dan integrasi antar-komponen.

## ✨ 3. Fitur Utama

### 3.1. Integrasi Mobile dengan Backend

Aplikasi Flutter berkomunikasi dengan backend FastAPI melalui HTTP REST API.

### 3.2. Health Check API

Backend menyediakan endpoint `/health` untuk memeriksa kondisi layanan.

Informasi yang diberikan meliputi:

- Status API.
- Waktu server.
- Status koneksi database.
- Versi MySQL jika pemeriksaan berhasil.

### 3.3. Monitoring Database

Aplikasi dapat menampilkan status database secara terpisah dari status API.

Ketika MySQL dihentikan, aplikasi tetap dapat mendeteksi bahwa API masih berjalan, tetapi database tidak dapat diakses.

### 3.4. Konfigurasi URL API

Pengguna dapat mengubah alamat backend melalui halaman pengaturan aplikasi Flutter.

Alamat yang digunakan dapat disimpan secara lokal menggunakan SharedPreferences.

### 3.5. Pengelolaan Database

Adminer disediakan untuk membantu melihat dan mengelola database MySQL melalui antarmuka web.

### 3.6. Containerization

Backend, MySQL, dan Adminer dijalankan sebagai layanan Docker Compose sehingga proses pengelolaannya lebih terstruktur.

## 🛠️ 4. Teknologi yang Digunakan

| Teknologi | Fungsi |
|---|---|
| Flutter | Framework aplikasi mobile |
| Dart | Bahasa pemrograman mobile |
| Python 3.12 | Bahasa pemrograman backend |
| FastAPI | Framework REST API |
| Uvicorn | ASGI server untuk FastAPI |
| SQLAlchemy | Pengelolaan koneksi dan query database |
| PyMySQL | Driver komunikasi Python dengan MySQL |
| Pydantic Settings | Pengelolaan konfigurasi environment |
| MySQL 8.4 | Sistem manajemen database |
| Adminer 5 | Antarmuka pengelolaan database |
| Docker | Containerization |
| Docker Compose | Pengelolaan beberapa layanan |
| SharedPreferences | Penyimpanan pengaturan lokal Flutter |
| SQLite | Penyimpanan data lokal aplikasi |

## 🏗️ 5. Arsitektur Sistem

Arsitektur TabungKu Cloud menggunakan pendekatan client-server.

```text
┌───────────────────────────────────────────────┐
│               MOBILE APPLICATION              │
│                                               │
│                   Flutter                     │
│                     Dart                      │
│                                               │
│  ┌─────────────────────────────────────────┐  │
│  │             User Interface              │  │
│  │                                         │  │
│  │  Pengaturan       Status Server         │  │
│  └────────────────────┬────────────────────┘  │
│                       │                       │
│                 HTTP Request                  │
└───────────────────────┼───────────────────────┘
                        │
                        │ GET /health
                        ▼
┌───────────────────────────────────────────────┐
│                  BACKEND API                  │
│                                               │
│                    FastAPI                    │
│                    Python                     │
│                                               │
│  ┌─────────────────────────────────────────┐  │
│  │              Health Check                │  │
│  └────────────────────┬────────────────────┘  │
│                       │                       │
│                  SQLAlchemy                   │
└───────────────────────┼───────────────────────┘
                        │
                        │ SQL Query
                        ▼
┌───────────────────────────────────────────────┐
│                   DATABASE                    │
│                                               │
│                    MySQL 8.4                  │
│                                               │
│               Database TabungKu               │
└───────────────────────────────────────────────┘

          ADMINER
             │
             └──── Antarmuka pengelolaan MySQL
```

### Penjelasan Arsitektur

1. Pengguna menjalankan aplikasi Flutter.
2. Flutter mengirim permintaan HTTP ke FastAPI.
3. FastAPI menerima permintaan melalui endpoint `/health`.
4. Backend menggunakan SQLAlchemy untuk membuka koneksi database.
5. MySQL menjalankan query pemeriksaan.
6. Backend mengembalikan hasil pemeriksaan dalam bentuk JSON.
7. Flutter membaca respons dan menampilkan status layanan.

Adminer berjalan sebagai layanan terpisah untuk membantu pengelolaan database.

**Catatan:** Aplikasi Flutter tidak mengakses MySQL secara langsung. Semua komunikasi database dilakukan melalui backend.

## 📁 6. Struktur Proyek

Berikut struktur direktori utama proyek:

```text
tabungku-cloud/
│
├── backend/
│   ├── app/
│   │   ├── __init__.py
│   │   ├── config.py
│   │   ├── database.py
│   │   └── main.py
│   │
│   ├── .dockerignore
│   ├── Dockerfile
│   ├── requirements.txt
│   └── README.md
│
├── docs/
│   └── screenshots/
│       ├── 01-docker-containers.png
│       ├── 02-swagger-api.png
│       ├── 03-adminer-database.png
│       ├── 04-mobile-database-connected.png
│       └── 05-mobile-database-disconnected.png
│
├── mobile/
│   ├── android/
│   ├── ios/
│   ├── lib/
│   ├── test/
│   ├── pubspec.yaml
│   └── README.md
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
| `backend/` | Source code backend FastAPI |
| `backend/app/` | Modul utama aplikasi backend |
| `backend/Dockerfile` | Instruksi pembangunan image backend |
| `backend/requirements.txt` | Dependensi Python |
| `mobile/` | Source code aplikasi Flutter |
| `mobile/lib/` | Kode utama aplikasi mobile |
| `mobile/test/` | Unit test aplikasi |
| `docs/` | Dokumentasi proyek |
| `docs/screenshots/` | Bukti visual pengujian |
| `.env` | Konfigurasi environment lokal |
| `.env.example` | Contoh konfigurasi environment |
| `.gitignore` | Daftar file yang diabaikan Git |
| `docker-compose.yml` | Konfigurasi layanan Docker Compose |
| `README.md` | Dokumentasi utama proyek |

## 🧩 7. Komponen Proyek

### 7.1. Mobile Application

Direktori `mobile/` berisi aplikasi Flutter yang digunakan sebagai antarmuka pengguna.

Tanggung jawab utamanya:

- Menampilkan informasi status server.
- Mengirim permintaan ke backend.
- Membaca respons API.
- Menampilkan status database.
- Mengelola pengaturan aplikasi.
- Menyimpan konfigurasi lokal.

Dokumentasi teknis dan cara menjalankan aplikasi tersedia pada:

[`mobile/README.md`](mobile/README.md)

### 7.2. Backend API

Direktori `backend/` berisi aplikasi FastAPI yang berfungsi sebagai penghubung antara Flutter dan MySQL.

Tanggung jawab utamanya:

- Menyediakan endpoint REST API.
- Memeriksa kondisi server.
- Membuka koneksi database menggunakan SQLAlchemy.
- Menjalankan query pemeriksaan MySQL.
- Mengembalikan respons JSON.
- Menangani kesalahan koneksi database.

Endpoint utama yang digunakan adalah:

```http
GET /health
```

Dokumentasi teknis backend tersedia pada:

[`backend/README.md`](backend/README.md)

### 7.3. Database MySQL

MySQL 8.4 digunakan sebagai database pada lingkungan backend.

Layanan ini berjalan dalam container Docker dan dapat diakses oleh backend melalui jaringan internal Docker Compose.

Port yang dipublikasikan ke komputer host adalah `3307`, sedangkan port internal MySQL adalah `3306`.

### 7.4. Adminer

Adminer merupakan antarmuka berbasis web yang digunakan untuk membantu pengelolaan database.

Adminer dapat digunakan untuk:

- Melakukan login ke server database.
- Melihat database.
- Melihat tabel.
- Memeriksa struktur database.
- Menjalankan query SQL.

Layanan ini tersedia melalui port `8081`.

## ⚙️ 8. Persyaratan Sistem

Sebelum menjalankan proyek, pastikan perangkat telah memiliki:

| Kebutuhan | Keterangan |
|---|---|
| Flutter SDK | Untuk menjalankan aplikasi mobile |
| Dart SDK | Bahasa pemrograman Flutter |
| Python 3.12 | Runtime backend |
| Docker | Menjalankan container |
| Docker Compose | Mengelola layanan backend |
| Android SDK | Menjalankan aplikasi Android |
| VS Code atau Android Studio | Lingkungan pengembangan |
| Perangkat Android | HP fisik atau Android Emulator |

Periksa Docker:

```bash
docker --version
docker compose version
```

Periksa Flutter:

```bash
flutter --version
flutter doctor
```

## 🔐 9. Konfigurasi Environment

Proyek menyediakan `.env.example` sebagai contoh konfigurasi environment.

### 9.1. Membuat File `.env`

Dari direktori utama proyek:

```bash
cp .env.example .env
```

Buka file konfigurasi:

```bash
code .env
```

Sesuaikan nilai environment variable berdasarkan konfigurasi yang tersedia pada `.env.example` dan `docker-compose.yml`.

Pastikan konfigurasi database, username, password, dan nama database sesuai antara layanan MySQL dan backend.

### 9.2. Fungsi File Environment

| File | Fungsi |
|---|---|
| `.env.example` | Template konfigurasi untuk pengguna proyek |
| `.env` | Konfigurasi aktual pada lingkungan lokal |

**Penting:**

- Jangan mengunggah `.env` yang berisi password atau kredensial asli ke repository publik.
- Gunakan `.env.example` untuk membagikan struktur konfigurasi tanpa membagikan nilai rahasia.
- Jangan mengganti konfigurasi database secara sembarangan karena backend dan MySQL harus menggunakan nilai yang saling sesuai.

## ▶️ 10. Menjalankan Proyek

Seluruh layanan backend dijalankan melalui Docker Compose, sedangkan aplikasi mobile dijalankan menggunakan Flutter.

### 10.1. Clone Repository

Jika proyek diperoleh melalui Git:

```bash
git clone URL_REPOSITORY
```

Masuk ke direktori proyek:

```bash
cd tabungku-cloud
```

### 10.2. Siapkan Environment

Buat file `.env`:

```bash
cp .env.example .env
```

Sesuaikan konfigurasi sesuai kebutuhan lingkungan lokal.

### 10.3. Build dan Jalankan Backend

Jalankan:

```bash
docker compose up -d --build
```

Perintah tersebut membangun image yang diperlukan dan menjalankan seluruh layanan dalam mode background.

### 10.4. Periksa Status Container

Jalankan:

```bash
docker compose ps
```

Pastikan layanan berikut sudah berjalan:

| Service | Port Host | Port Container |
|---|---:|---:|
| API | 8000 | 8000 |
| MySQL | 3307 | 3306 |
| Adminer | 8081 | 8080 |

Tunggu sampai MySQL menunjukkan kondisi `healthy`.

### 10.5. Periksa Backend

Buka:

```text
http://localhost:8000/docs
```

Pastikan dokumentasi Swagger UI muncul.

Coba endpoint:

```bash
curl -i http://localhost:8000/health
```

Jika backend dan database berjalan normal, endpoint akan mengembalikan HTTP 200.

### 10.6. Jalankan Mobile

Masuk ke direktori mobile:

```bash
cd mobile
```

Unduh dependensi:

```bash
flutter pub get
```

Periksa perangkat:

```bash
flutter devices
```

Untuk Android fisik melalui USB Debugging, jalankan:

```bash
adb reverse tcp:8000 tcp:8000
```

Pastikan URL API pada aplikasi menggunakan:

```text
http://127.0.0.1:8000
```

Jalankan aplikasi:

```bash
flutter run
```

Untuk konfigurasi lebih lengkap, baca [`mobile/README.md`](mobile/README.md).

## 🌐 11. Mengakses Layanan

Setelah seluruh container berjalan, layanan dapat diakses melalui alamat berikut:

| Layanan | Alamat | Keterangan |
|---|---|---|
| FastAPI | [http://localhost:8000](http://localhost:8000) | Halaman beranda API |
| Swagger UI | [http://localhost:8000/docs](http://localhost:8000/docs) | Dokumentasi dan pengujian API |
| Health Check | [http://localhost:8000/health](http://localhost:8000/health) | Pemeriksaan API dan database |
| Adminer | [http://localhost:8081](http://localhost:8081) | Pengelolaan database |

### Konfigurasi Adminer

Untuk mengakses database melalui Adminer, gunakan informasi koneksi yang sesuai dengan konfigurasi Docker Compose.

| Kolom | Nilai |
|---|---|
| Sistem | MySQL |
| Server | `mysql` |
| Username | Sesuai `.env` |
| Password | Sesuai `.env` |
| Database | Sesuai `.env` |

Nama server menggunakan `mysql` karena Adminer dan MySQL berada dalam jaringan Docker Compose yang sama.

## 🧪 12. Pengujian Sistem

Pengujian dilakukan untuk memastikan seluruh komponen dapat berkomunikasi dengan baik.

### 12.1. Pengujian Container

Periksa status seluruh container:

```bash
docker compose ps
```

Pastikan API, MySQL, dan Adminer berjalan.

### 12.2. Pengujian Endpoint API

Jalankan:

```bash
curl -i http://localhost:8000/health
```

Jika seluruh layanan berjalan normal, backend mengembalikan HTTP 200.

### 12.3. Pengujian Database Terhubung

Pastikan MySQL berjalan:

```bash
docker compose ps
```

Buka aplikasi mobile dan masuk ke halaman Status Server.

Hasil yang diharapkan:

- API berstatus terhubung.
- Database berstatus terhubung.
- Versi MySQL ditampilkan.

### 12.4. Pengujian Database Terputus

Hentikan service MySQL:

```bash
docker compose stop mysql
```

Kemudian lakukan pemeriksaan kembali melalui aplikasi mobile.

Hasil yang diharapkan:

- API tetap dapat diakses.
- Status API tetap terhubung.
- Status database berubah menjadi terputus.

Backend mengembalikan HTTP 503 ketika pemeriksaan database gagal.

### 12.5. Pengujian Database Aktif Kembali

Jalankan kembali MySQL:

```bash
docker compose start mysql
```

Tunggu sampai MySQL kembali sehat.

Periksa ulang aplikasi mobile.

Hasil yang diharapkan:

- API tetap terhubung.
- Database kembali terhubung.
- Versi MySQL kembali ditampilkan.

### 12.6. Pengujian Flutter

Masuk ke direktori mobile:

```bash
cd mobile
```

Jalankan analisis kode:

```bash
flutter analyze
```

Jalankan unit test:

```bash
flutter test
```

Hasil pengujian pada tahap pengembangan:

```text
No issues found!

00:06 +8: All tests passed!
```

## 🐳 13. Perintah Docker Compose

Untuk mempermudah pengelolaan proyek, berikut perintah Docker Compose yang digunakan.

| Perintah | Fungsi |
|---|---|
| `docker compose up -d` | Menjalankan seluruh layanan |
| `docker compose up -d --build` | Build ulang dan menjalankan layanan |
| `docker compose stop` | Menghentikan seluruh layanan tanpa menghapus container |
| `docker compose start` | Menjalankan kembali container yang berhenti |
| `docker compose restart` | Memulai ulang seluruh layanan |
| `docker compose ps` | Memeriksa status container |
| `docker compose logs -f` | Memantau log seluruh layanan |
| `docker compose down` | Menghentikan dan menghapus container serta network |

### Alias Zsh

Pengguna Zsh dapat menambahkan alias berikut ke `~/.zshrc`:

```bash
# Docker Compose Aliases

alias dcu='docker compose up -d'
alias dcub='docker compose up -d --build'
alias dcd='docker compose down'
alias dcs='docker compose stop'
alias dcstart='docker compose start'
alias dcr='docker compose restart'
alias dcp='docker compose ps'
alias dcl='docker compose logs -f'
```

Muat ulang konfigurasi:

```bash
source ~/.zshrc
```

Daftar alias:

| Alias | Fungsi |
|---|---|
| `dcu` | Menjalankan seluruh layanan |
| `dcub` | Build ulang dan menjalankan layanan |
| `dcd` | Menghapus container dan network |
| `dcs` | Menghentikan seluruh layanan |
| `dcstart` | Menjalankan kembali container |
| `dcr` | Restart seluruh layanan |
| `dcp` | Melihat status container |
| `dcl` | Melihat log seluruh layanan |

Alias tersebut bersifat opsional. Perintah Docker Compose asli tetap dapat digunakan tanpa konfigurasi alias.

**Perhatian:** Hindari penggunaan `docker compose down -v` karena dapat menghapus named volume database dan menyebabkan data MySQL hilang.

## 📸 14. Dokumentasi Screenshot

Dokumentasi visual proyek disimpan pada:

```text
docs/screenshots/
```

### 14.1. Infrastruktur Backend

| Docker Containers | Swagger API | Adminer |
|:---:|:---:|:---:|
| ![Docker Containers](docs/screenshots/01-docker-containers.png) | ![Swagger API](docs/screenshots/02-swagger-api.png) | ![Adminer](docs/screenshots/03-adminer-database.png) |
| `01-docker-containers.png` | `02-swagger-api.png` | `03-adminer-database.png` |

### 14.2. Pengujian Aplikasi Mobile

| Database Connected | Database Disconnected |
|:---:|:---:|
| ![Database Connected](docs/screenshots/04-mobile-database-connected.png) | ![Database Disconnected](docs/screenshots/05-mobile-database-disconnected.png) |
| `04-mobile-database-connected.png` | `05-mobile-database-disconnected.png` |

Dokumentasi tersebut memperlihatkan kondisi infrastruktur dan hasil pengujian integrasi aplikasi dengan backend serta database.

## 🔧 15. Troubleshooting

### 15.1. Container Tidak Berjalan

Periksa status:

```bash
docker compose ps
```

Periksa log:

```bash
docker compose logs
```

Jika diperlukan, bangun ulang layanan:

```bash
docker compose up -d --build
```

### 15.2. API Tidak Dapat Diakses

Periksa log backend:

```bash
docker compose logs api
```

Pastikan service API berjalan dan port 8000 tidak mengalami konflik.

### 15.3. Database Tidak Terhubung

Periksa status MySQL:

```bash
docker compose ps
```

Periksa log:

```bash
docker compose logs mysql
```

Pastikan konfigurasi database dan environment variable sudah sesuai.

### 15.4. Adminer Tidak Dapat Terhubung ke MySQL

Pastikan:

- Container Adminer berjalan.
- Container MySQL berjalan.
- Server Adminer menggunakan nama service `mysql`.
- Username dan password sesuai konfigurasi database.

### 15.5. Aplikasi Mobile Tidak Dapat Mengakses API

Untuk Android fisik melalui USB, jalankan:

```bash
adb reverse tcp:8000 tcp:8000
```

Periksa kembali URL API pada halaman Pengaturan.

### 15.6. Dependensi Flutter Bermasalah

Masuk ke direktori mobile:

```bash
cd mobile
```

Kemudian jalankan:

```bash
flutter clean
flutter pub get
```

## 📚 16. Dokumentasi Komponen

Setiap komponen proyek memiliki dokumentasi tersendiri agar penjelasan teknis lebih terstruktur.

| Komponen | Lokasi | Dokumentasi |
|---|---|---|
| Mobile Application | `mobile/` | [Mobile README](mobile/README.md) |
| Backend API | `backend/` | [Backend README](backend/README.md) |
| Dokumentasi Utama | Root proyek | `README.md` |

Untuk dokumentasi praktikum secara keseluruhan, silakan lihat README pada direktori induk `praktikum/`.

## 👨‍💻 17. Informasi Pengembang

Proyek TabungKu Cloud dikembangkan sebagai bagian dari kegiatan praktikum perkuliahan.

| Informasi | Keterangan |
|---|---|
| Nama | Ilham Firmansyah |
| NIM | 20240801102 |
| Perguruan Tinggi | Universitas Esa Unggul |
| Fakultas | Fakultas Ilmu Komputer |
| Program Studi | Informatika |
| Angkatan | 2024 |
| Mata Kuliah | Pemrograman Mobile |
| Proyek | TabungKu Cloud |
| Pertemuan | Pertemuan 8 |

---

**TabungKu Cloud**

*Praktikum Pemrograman Mobile — Pertemuan 8*

Dikembangkan sebagai proyek pembelajaran integrasi aplikasi mobile, REST API, database, dan Docker Compose.