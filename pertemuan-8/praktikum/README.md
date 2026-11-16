# Praktikum Pemrograman Mobile — Pertemuan 8

Repository ini berisi implementasi dan dokumentasi kegiatan praktikum mata kuliah **Pemrograman Mobile Pertemuan 8**.

Pada pertemuan ini, praktikum berfokus pada pengembangan aplikasi mobile menggunakan Flutter yang terintegrasi dengan backend FastAPI dan database MySQL melalui Docker Compose.

Seluruh implementasi utama praktikum disusun dalam proyek **TabungKu Cloud** agar source code, konfigurasi, pengujian, dan dokumentasi berada dalam satu struktur yang terorganisasi.

---

## 📌 Daftar Isi

- [1. Tentang Praktikum](#-1-tentang-praktikum)
- [2. Tujuan Praktikum](#-2-tujuan-praktikum)
- [3. Daftar Proyek](#-3-daftar-proyek)
- [4. Struktur Direktori](#-4-struktur-direktori)
- [5. Teknologi yang Digunakan](#-5-teknologi-yang-digunakan)
- [6. Dokumentasi Proyek](#-6-dokumentasi-proyek)
- [7. Cara Menjalankan Praktikum](#-7-cara-menjalankan-praktikum)
- [8. Dokumentasi dan Bukti Pengujian](#-8-dokumentasi-dan-bukti-pengujian)
- [9. Hubungan dengan Folder Tugas](#-9-hubungan-dengan-folder-tugas)
- [10. Informasi Pengembang](#-10-informasi-pengembang)

---

## 📖 1. Tentang Praktikum

Praktikum Pertemuan 8 merupakan bagian dari kegiatan pembelajaran mata kuliah Pemrograman Mobile.

Implementasi praktikum dikembangkan melalui proyek TabungKu Cloud, yaitu aplikasi mobile yang berkomunikasi dengan backend melalui REST API dan menggunakan MySQL sebagai database pada lingkungan server.

Proyek ini juga menerapkan Docker Compose untuk menjalankan beberapa layanan backend dalam satu lingkungan pengembangan.

Dokumentasi disusun secara bertingkat agar setiap komponen memiliki penjelasan tersendiri dan mudah dipelajari.

## 🎯 2. Tujuan Praktikum

Beberapa tujuan dari kegiatan praktikum ini adalah:

- Mengembangkan aplikasi mobile menggunakan Flutter.
- Mengintegrasikan aplikasi mobile dengan REST API.
- Mengimplementasikan backend menggunakan FastAPI.
- Menghubungkan backend dengan database MySQL.
- Memahami proses pemeriksaan status API dan database.
- Menggunakan Docker Compose untuk menjalankan layanan.
- Melakukan pengujian integrasi antar-komponen.
- Menyusun dokumentasi source code dan hasil pengujian.

## 📂 3. Daftar Proyek

### TabungKu Cloud

<details>
<summary><strong>Informasi proyek</strong></summary>

**TabungKu Cloud** merupakan proyek utama yang digunakan untuk mengimplementasikan kegiatan praktikum Pertemuan 8.

Proyek ini terdiri dari aplikasi Flutter, backend FastAPI, database MySQL, dan Adminer.

Fungsi utama yang dikembangkan adalah pemeriksaan kondisi server dan koneksi database melalui endpoint health check.

</details>

Dokumentasi utama:

**[Buka Dokumentasi TabungKu Cloud](tabungku-cloud/README.md)**

## 📁 4. Struktur Direktori

Struktur folder praktikum:

```text
praktikum/
│
├── README.md
│
└── tabungku-cloud/
    ├── README.md
    │
    ├── backend/
    │   ├── app/
    │   ├── Dockerfile
    │   ├── requirements.txt
    │   └── README.md
    │
    ├── mobile/
    │   ├── android/
    │   ├── ios/
    │   ├── lib/
    │   ├── test/
    │   └── README.md
    │
    ├── docs/
    │   └── screenshots/
    │
    ├── .env
    ├── .env.example
    ├── .gitignore
    └── docker-compose.yml
```

### Penjelasan Direktori

| Direktori/File | Fungsi |
|---|---|
| `tabungku-cloud/` | Menyimpan seluruh implementasi proyek utama |
| `tabungku-cloud/backend/` | Source code backend FastAPI |
| `tabungku-cloud/mobile/` | Source code aplikasi Flutter |
| `tabungku-cloud/docs/` | Dokumentasi dan bukti pengujian |
| `docker-compose.yml` | Konfigurasi layanan Docker Compose |
| `.env.example` | Contoh konfigurasi environment |
| `README.md` | Dokumentasi pada setiap tingkat direktori |

## 🛠️ 5. Teknologi yang Digunakan

| Teknologi | Kegunaan |
|---|---|
| Flutter | Pengembangan aplikasi mobile |
| Dart | Bahasa pemrograman mobile |
| Python | Bahasa pemrograman backend |
| FastAPI | Framework REST API |
| Uvicorn | Menjalankan backend FastAPI |
| SQLAlchemy | Pengelolaan koneksi database |
| PyMySQL | Driver koneksi MySQL |
| MySQL 8.4 | Database backend |
| Adminer 5 | Antarmuka pengelolaan database |
| Docker | Menjalankan container |
| Docker Compose | Mengelola beberapa layanan |

## 📚 6. Dokumentasi Proyek

Dokumentasi dibuat secara bertingkat agar pembahasan setiap komponen tidak bercampur.

| Dokumentasi | Lokasi | Isi |
|---|---|---|
| Dokumentasi Praktikum | `praktikum/README.md` | Indeks kegiatan praktikum |
| Dokumentasi Utama | `tabungku-cloud/README.md` | Gambaran keseluruhan proyek |
| Dokumentasi Mobile | `tabungku-cloud/mobile/README.md` | Flutter, konfigurasi API, dan pengujian mobile |
| Dokumentasi Backend | `tabungku-cloud/backend/README.md` | FastAPI, SQLAlchemy, dan koneksi MySQL |

## ▶️ 7. Cara Menjalankan Praktikum

Untuk menjalankan implementasi praktikum, ikuti langkah berikut.

### 7.1. Masuk ke Direktori Proyek

```bash
cd tabungku-cloud
```

### 7.2. Menyiapkan Environment

Buat file konfigurasi lokal:

```bash
cp .env.example .env
```

Sesuaikan nilai konfigurasi dengan kebutuhan lingkungan pengembangan.

### 7.3. Menjalankan Backend

Jalankan seluruh layanan menggunakan Docker Compose:

```bash
docker compose up -d --build
```

Periksa status container:

```bash
docker compose ps
```

Pastikan layanan API, MySQL, dan Adminer berjalan.

### 7.4. Menjalankan Aplikasi Mobile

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

Jalankan aplikasi:

```bash
flutter run
```

Untuk petunjuk lengkap mengenai konfigurasi URL API dan perangkat Android, baca dokumentasi Mobile Application.

## 📸 8. Dokumentasi dan Bukti Pengujian

Bukti pelaksanaan praktikum disimpan pada:

```text
tabungku-cloud/docs/screenshots/
```

Dokumentasi tersebut mencakup:

1. Kondisi container Docker Compose.
2. Dokumentasi endpoint melalui Swagger UI.
3. Pengelolaan database melalui Adminer.
4. Pengujian ketika database terhubung.
5. Pengujian ketika database tidak terhubung.

Seluruh screenshot dan penjelasannya dapat dilihat melalui [Dokumentasi TabungKu Cloud](tabungku-cloud/README.md#-14-dokumentasi-screenshot).

## 📝 9. Hubungan dengan Folder Tugas

Folder `tugas/` pada direktori `pertemuan-8/` disediakan sebagai bagian dari pengorganisasian materi dan pengumpulan kegiatan pertemuan.

Untuk implementasi yang berkaitan dengan proyek praktikum ini, pengerjaannya telah disatukan dalam direktori `praktikum/tabungku-cloud/`.

Dengan demikian, source code dan dokumentasi implementasi tidak perlu digandakan ke folder terpisah.

Apabila ingin melihat hasil implementasi dan penjelasannya, silakan kunjungi:

**[Dokumentasi TabungKu Cloud](tabungku-cloud/README.md)**

Informasi mengenai pengorganisasian tugas juga tersedia pada [`../tugas/README.md`](../tugas/README.md).

## 👨‍💻 10. Informasi Pengembang

Praktikum ini dikerjakan sebagai bagian dari kegiatan perkuliahan.

| Informasi | Keterangan |
|---|---|
| Nama | Ilham Firmansyah |
| NIM | 20240801102 |
| Perguruan Tinggi | Universitas Esa Unggul |
| Fakultas | Fakultas Ilmu Komputer |
| Program Studi | Informatika |
| Angkatan | 2024 |
| Mata Kuliah | Pemrograman Mobile |
| Pertemuan | Pertemuan 8 |

---

**Praktikum Pemrograman Mobile — Pertemuan 8**

Dikembangkan sebagai dokumentasi dan implementasi pembelajaran integrasi aplikasi mobile, REST API, database, dan Docker Compose.