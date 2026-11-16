# Pertemuan 8 — Integrasi Aplikasi Mobile dengan Backend API dan Database

## 1. Deskripsi

Pertemuan 8 merupakan bagian dari pembelajaran Pemrograman Mobile yang berfokus pada integrasi aplikasi mobile dengan layanan backend dan database.

Pada pertemuan ini, mahasiswa mempelajari bagaimana aplikasi mobile berkomunikasi dengan backend API untuk memperoleh informasi dari server, serta memahami bagaimana backend berinteraksi dengan database sebagai tempat penyimpanan data.

Materi tersebut diterapkan melalui pengembangan proyek **TabungKu Cloud**, yaitu aplikasi berbasis Flutter yang terintegrasi dengan backend menggunakan FastAPI dan database MySQL.

Selain itu, penggunaan Docker dan Docker Compose diterapkan untuk membantu menjalankan serta mengelola layanan backend dan database dalam lingkungan container.

## 2. Tujuan Pembelajaran

Setelah menyelesaikan materi dan praktikum, mahasiswa diharapkan mampu:

1. Memahami konsep komunikasi antara aplikasi mobile dan backend API.
2. Memahami konsep REST API dan HTTP request.
3. Menggunakan FastAPI untuk membangun layanan backend.
4. Menghubungkan backend dengan database MySQL menggunakan SQLAlchemy.
5. Mengelola layanan backend dan database menggunakan Docker Compose.
6. Mengimplementasikan endpoint untuk memeriksa status server dan database.
7. Menghubungkan aplikasi Flutter dengan backend API.
8. Mengelola konfigurasi alamat API pada aplikasi mobile.
9. Menangani kondisi ketika server atau database tidak dapat diakses.
10. Melakukan pengujian terhadap koneksi aplikasi, backend, dan database.

## 3. Materi Pembelajaran

### 3.1 Integrasi Aplikasi Mobile dan Backend

Integrasi aplikasi mobile dengan backend memungkinkan aplikasi melakukan komunikasi dengan server untuk memperoleh maupun mengirimkan data.

Pada proyek TabungKu Cloud, aplikasi Flutter bertindak sebagai client yang mengirimkan HTTP request ke backend API.

### 3.2 REST API dan FastAPI

REST API merupakan salah satu pendekatan untuk menyediakan layanan komunikasi antara aplikasi client dan server.

FastAPI digunakan untuk membangun backend API dengan bahasa pemrograman Python.

Pada implementasi ini, terdapat beberapa endpoint utama:

| Endpoint | Fungsi |
|---|---|
| `/` | Menampilkan informasi dasar API. |
| `/health` | Memeriksa status API dan koneksi database. |
| `/docs` | Menampilkan dokumentasi API menggunakan Swagger UI. |

### 3.3 Database MySQL dan SQLAlchemy

MySQL digunakan sebagai sistem manajemen database relasional.

SQLAlchemy digunakan untuk mengelola koneksi dan interaksi antara backend dengan database.

Pada proyek ini, backend melakukan pemeriksaan koneksi database melalui perintah SQL untuk memperoleh informasi versi MySQL.

### 3.4 Docker dan Docker Compose

Docker digunakan untuk menjalankan aplikasi dalam lingkungan container.

Docker Compose membantu mengelola beberapa layanan sekaligus, seperti:

- Backend API menggunakan FastAPI.
- Database menggunakan MySQL.
- Adminer sebagai antarmuka pengelolaan database.

Dengan Docker Compose, seluruh layanan dapat dijalankan melalui satu konfigurasi.

### 3.5 HTTP Request pada Flutter

Aplikasi Flutter menggunakan HTTP request untuk berkomunikasi dengan backend API.

Pada implementasi TabungKu Cloud, aplikasi melakukan permintaan ke endpoint `/health` untuk memperoleh informasi status server dan database.

Hasil respons kemudian diproses dan ditampilkan pada antarmuka aplikasi.

### 3.6 Penanganan Koneksi dan Error

Aplikasi perlu menangani berbagai kondisi koneksi, seperti:

1. Backend API dapat diakses.
2. Database berhasil terhubung.
3. Database mengalami gangguan.
4. Backend tidak dapat diakses.
5. Permintaan mengalami timeout.

Informasi tersebut digunakan untuk memberikan status koneksi yang sesuai kepada pengguna.

## 4. Implementasi Praktikum

Materi pada pertemuan ini diterapkan melalui proyek **TabungKu Cloud**.

Proyek ini mengintegrasikan tiga komponen utama:

1. **Mobile Application:** Dibangun menggunakan Flutter dan Dart.
2. **Backend API:** Dibangun menggunakan FastAPI dan Python.
3. **Database:** Menggunakan MySQL sebagai penyimpanan data.

Selain ketiga komponen tersebut, Docker Compose digunakan untuk mengelola layanan backend dan database.

### 4.1 Fitur Implementasi

Beberapa fitur yang diterapkan dalam proyek ini meliputi:

- Pemeriksaan status koneksi backend API.
- Pemeriksaan status koneksi database MySQL.
- Menampilkan versi MySQL.
- Menampilkan waktu server.
- Menampilkan informasi waktu respons API.
- Mengatur alamat API melalui halaman pengaturan.
- Menyimpan konfigurasi aplikasi menggunakan SharedPreferences.
- Menangani kondisi ketika database atau backend tidak tersedia.

### 4.2 Struktur Direktori Proyek

```text
tabungku-cloud/
│
├── backend/
│   ├── app/
│   │   ├── __init__.py
│   │   ├── config.py
│   │   ├── database.py
│   │   └── main.py
│   ├── Dockerfile
│   ├── requirements.txt
│   └── README.md
│
├── mobile/
│   ├── lib/
│   │   ├── config/
│   │   ├── pages/
│   │   ├── services/
│   │   ├── state/
│   │   └── main.dart
│   ├── test/
│   └── README.md
│
├── docs/
│   └── screenshots/
│
├── .env
├── .env.example
├── .gitignore
├── docker-compose.yml
└── README.md
```

### 4.3 Pengujian Aplikasi

Pengujian dilakukan untuk memastikan komunikasi antara aplikasi mobile, backend API, dan database berjalan sesuai dengan yang diharapkan.

Beberapa pengujian yang dilakukan:

1. Menjalankan seluruh layanan menggunakan Docker Compose.
2. Memastikan backend API dapat diakses.
3. Memeriksa koneksi database melalui endpoint `/health`.
4. Menghubungkan aplikasi Flutter dengan backend.
5. Menguji kondisi ketika database dihentikan.
6. Menguji kembali koneksi setelah database dijalankan.

Pengujian aplikasi Flutter juga dilakukan menggunakan `flutter analyze` dan `flutter test`.

## 5. Dokumentasi Praktikum

Seluruh implementasi praktikum disimpan dalam direktori:

```text
praktikum/tabungku-cloud/
```

Dokumentasi proyek dibagi menjadi beberapa bagian:

| Dokumentasi | Keterangan |
|---|---|
| [README Proyek](praktikum/tabungku-cloud/README.md) | Penjelasan umum dan panduan menjalankan proyek. |
| [README Backend](praktikum/tabungku-cloud/backend/README.md) | Penjelasan implementasi backend API. |
| [README Mobile](praktikum/tabungku-cloud/mobile/README.md) | Penjelasan implementasi aplikasi Flutter. |

## 6. Dokumentasi Screenshot

Dokumentasi screenshot hasil implementasi disimpan dalam direktori:

```text
praktikum/tabungku-cloud/docs/screenshots/
```

Screenshot digunakan sebagai bukti proses implementasi dan pengujian, meliputi:

- Menjalankan container Docker.
- Tampilan dokumentasi API melalui Swagger.
- Pengelolaan database menggunakan Adminer.
- Tampilan aplikasi ketika backend dan database terhubung.
- Tampilan aplikasi ketika koneksi database mengalami gangguan.

## 7. Dokumentasi Tugas

Dokumentasi dan pengorganisasian tugas pertemuan ini disimpan dalam direktori:

```text
tugas/
```

Implementasi yang berkaitan dengan proyek TabungKu Cloud diintegrasikan ke dalam proyek praktikum agar source code tidak perlu dibuat dalam dua salinan.

Dokumentasi tugas dapat diakses melalui [README Tugas](tugas/README.md).

## 8. Informasi Pengembang

| Keterangan | Informasi |
|---|---|
| Nama | Ilham Firmansyah |
| NIM | 20240801102 |
| Perguruan Tinggi | Universitas Esa Unggul |
| Fakultas | Fakultas Ilmu Komputer |
| Program Studi | Informatika |
| Angkatan | 2024 |
| Mata Kuliah | Pemrograman Mobile |

---

**Pemrograman Mobile — Pertemuan 8**  
*Universitas Esa Unggul*