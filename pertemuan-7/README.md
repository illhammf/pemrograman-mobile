# Pertemuan 7 — Penyimpanan Data Lokal dan Pengelolaan Data pada Flutter

## 1. Deskripsi

Pertemuan 7 merupakan bagian dari pembelajaran Pemrograman Mobile yang berfokus pada pengelolaan dan penyimpanan data lokal dalam aplikasi Flutter.

Pada pertemuan ini, mahasiswa mempelajari bagaimana aplikasi mobile menyimpan, membaca, mengubah, dan menghapus data secara lokal tanpa harus selalu bergantung pada koneksi internet maupun layanan backend.

Materi tersebut diterapkan melalui pengembangan aplikasi **TabungKu**, yaitu aplikasi berbasis Flutter untuk membantu pengguna mencatat dan mengelola kegiatan tabungan.

Aplikasi ini menggunakan SQLite sebagai media penyimpanan data utama dan SharedPreferences untuk menyimpan pengaturan aplikasi. Selain itu, beberapa fitur tambahan diterapkan untuk mendukung pengelolaan data, penyajian laporan, serta pemantauan target tabungan.

## 2. Tujuan Pembelajaran

Setelah menyelesaikan materi dan praktikum, mahasiswa diharapkan mampu:

1. Memahami konsep penyimpanan data lokal pada aplikasi mobile.
2. Menggunakan SQLite sebagai database lokal pada Flutter.
3. Mengimplementasikan operasi CRUD (*Create, Read, Update, Delete*).
4. Membuat model data untuk merepresentasikan informasi aplikasi.
5. Mengelola data dan melakukan pemisahan antara tampilan dengan proses pengolahan data.
6. Menggunakan SharedPreferences untuk menyimpan pengaturan aplikasi.
7. Mengimplementasikan navigasi menggunakan beberapa tab.
8. Menampilkan data dalam bentuk laporan dan rekapitulasi.
9. Menerapkan pencarian dan penyaringan data.
10. Mengimplementasikan fitur tambahan untuk mendukung pengelolaan dan pemantauan tabungan.

## 3. Materi Pembelajaran

### 3.1 Penyimpanan Data Lokal

Penyimpanan data lokal memungkinkan aplikasi menyimpan informasi langsung pada perangkat pengguna.

Dengan penyimpanan lokal, data yang telah disimpan tetap dapat diakses tanpa harus selalu terhubung ke internet.

Pada proyek TabungKu, SQLite digunakan untuk menyimpan data kegiatan tabungan.

### 3.2 SQLite pada Flutter

SQLite merupakan sistem database relasional yang dapat digunakan untuk menyimpan data secara lokal pada perangkat.

Dalam implementasinya, SQLite digunakan untuk mengelola data kegiatan tabungan, mulai dari menambahkan data, menampilkan data, memperbarui data, hingga menghapus data.

### 3.3 Operasi CRUD

CRUD merupakan empat operasi dasar dalam pengelolaan data:

| Operasi | Keterangan |
|---|---|
| Create | Menambahkan data baru. |
| Read | Membaca dan menampilkan data. |
| Update | Memperbarui data yang sudah tersimpan. |
| Delete | Menghapus data yang tidak diperlukan. |

Keempat operasi tersebut diterapkan pada pengelolaan kegiatan dalam aplikasi TabungKu.

### 3.4 Model Data

Model data digunakan untuk merepresentasikan struktur informasi yang digunakan dalam aplikasi.

Pada proyek ini, model `Kegiatan` digunakan untuk mengelola informasi kegiatan tabungan, sehingga proses pengolahan data menjadi lebih terstruktur.

### 3.5 SharedPreferences

SharedPreferences digunakan untuk menyimpan data sederhana dalam bentuk pasangan key-value.

Pada aplikasi TabungKu, SharedPreferences digunakan untuk menyimpan pengaturan aplikasi, sehingga konfigurasi pengguna tetap tersedia ketika aplikasi dibuka kembali.

### 3.6 Navigasi dan Pengelolaan Tampilan

Aplikasi menggunakan navigasi berbasis tab untuk memisahkan beberapa bagian utama.

Tiga bagian utama yang diterapkan meliputi:

1. **Hari Ini:** Menampilkan kegiatan dan informasi tabungan.
2. **Laporan:** Menampilkan laporan dan rekapitulasi data.
3. **Pengaturan:** Mengelola konfigurasi aplikasi.

### 3.7 Penyajian Laporan

Data yang tersimpan dapat diolah dan ditampilkan menjadi informasi yang lebih mudah dipahami.

Pada proyek TabungKu, laporan mencakup pengelompokan berdasarkan kategori dan rekapitulasi kegiatan selama tujuh hari.

Selain itu, format rupiah dan tanggal digunakan agar informasi yang ditampilkan lebih mudah dibaca.

## 4. Implementasi Praktikum

Materi pada pertemuan ini diterapkan melalui pengembangan aplikasi **TabungKu** menggunakan Flutter dan Dart.

Aplikasi ini dikembangkan untuk membantu pengguna mencatat kegiatan tabungan, mengelola data, serta melihat perkembangan tabungan melalui laporan.

### 4.1 Fitur Implementasi

Beberapa fitur yang diterapkan dalam proyek ini meliputi:

- Menambahkan kegiatan tabungan.
- Menampilkan daftar kegiatan.
- Mengubah data kegiatan.
- Menghapus data kegiatan.
- Menyimpan data menggunakan SQLite.
- Menyimpan pengaturan menggunakan SharedPreferences.
- Menampilkan kegiatan berdasarkan tab Hari Ini.
- Menampilkan laporan berdasarkan kategori.
- Menampilkan rekapitulasi kegiatan selama tujuh hari.
- Melakukan pencarian dan penyaringan kegiatan.
- Menampilkan progres target tabungan dengan animasi.
- Mengekspor laporan ke dalam format CSV.
- Menampilkan nominal dalam format rupiah dan tanggal dalam format yang mudah dibaca.

### 4.2 Struktur Direktori Proyek

Berikut gambaran struktur direktori proyek TabungKu:

```text
tabungku/
│
├── lib/
│   ├── models/
│   │   └── kegiatan.dart
│   │
│   ├── database/
│   │
│   ├── services/
│   │
│   ├── pages/
│   │
│   ├── widgets/
│   │
│   └── main.dart
│
├── test/
│
├── assets/
│
├── pubspec.yaml
└── README.md
```

Struktur di atas merupakan gambaran pengelompokan komponen aplikasi. Penyesuaian nama direktori dan file mengikuti struktur aktual proyek.

### 4.3 Pengujian Aplikasi

Pengujian dilakukan untuk memastikan setiap fitur aplikasi dapat berjalan sesuai dengan fungsinya.

Beberapa aspek yang menjadi perhatian dalam pengujian meliputi:

1. Penambahan data kegiatan baru.
2. Penampilan data yang telah tersimpan.
3. Perubahan informasi kegiatan.
4. Penghapusan data kegiatan.
5. Penyimpanan dan pemuatan kembali pengaturan aplikasi.
6. Navigasi antarhalaman.
7. Penampilan laporan dan rekapitulasi.
8. Fungsi pencarian dan penyaringan data.
9. Penampilan progres target tabungan.
10. Proses ekspor laporan ke format CSV.

## 5. Dokumentasi Praktikum

Implementasi aplikasi TabungKu disimpan dalam direktori:

```text
praktikum/
```

Dokumentasi lengkap mengenai aplikasi, struktur kode, teknologi yang digunakan, dan panduan menjalankan proyek dapat dilihat melalui README pada direktori proyek.

## 6. Dokumentasi Screenshot

Screenshot digunakan sebagai dokumentasi visual hasil implementasi aplikasi.

Beberapa tampilan yang dapat didokumentasikan meliputi:

- Halaman utama TabungKu.
- Halaman daftar kegiatan.
- Form tambah dan ubah kegiatan.
- Halaman laporan.
- Halaman pengaturan.
- Tampilan progres target tabungan.
- Hasil ekspor laporan CSV.

## 7. Dokumentasi Tugas

Dokumentasi dan implementasi tugas Pertemuan 7 disimpan dalam direktori:

```text
tugas/
```

Bagian ini digunakan untuk mengorganisasi dokumentasi tugas dan hasil implementasi yang berkaitan dengan materi pertemuan.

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

**Pemrograman Mobile — Pertemuan 7**  
*Universitas Esa Unggul*