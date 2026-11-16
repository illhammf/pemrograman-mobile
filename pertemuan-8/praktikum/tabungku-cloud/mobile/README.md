# TabungKu Cloud - Mobile Application

Aplikasi mobile **TabungKu Cloud** merupakan bagian dari proyek praktikum Pemrograman Mobile Pertemuan 8. Aplikasi ini dikembangkan menggunakan Flutter dan Dart dengan integrasi REST API dari backend FastAPI serta database MySQL.

Aplikasi ini memungkinkan pengguna memantau konektivitas antara aplikasi mobile, server API, dan database MySQL secara langsung.

## 📌 Daftar Isi

- [Tentang Aplikasi](#-tentang-aplikasi)
- [Fitur Utama](#-fitur-utama)
- [Teknologi yang Digunakan](#-teknologi-yang-digunakan)
- [Struktur Folder](#-struktur-folder)
- [Persyaratan Sistem](#-persyaratan-sistem)
- [Persiapan Proyek](#-persiapan-proyek)
- [Konfigurasi URL API](#-konfigurasi-url-api)
- [Menjalankan Aplikasi](#-menjalankan-aplikasi)
- [Pengujian Aplikasi](#-pengujian-aplikasi)
- [Dokumentasi Screenshot](#-dokumentasi-screenshot)
- [Troubleshooting](#-troubleshooting)
- [Bagian dari Proyek](#-bagian-dari-proyek)

## 📖 Tentang Aplikasi

TabungKu Cloud Mobile merupakan aplikasi Flutter yang dikembangkan untuk menghubungkan antarmuka mobile dengan layanan backend.

Pada praktikum ini, aplikasi diintegrasikan dengan backend FastAPI yang menyediakan endpoint `/health` untuk memeriksa kondisi server dan koneksi database.

Pemeriksaan dilakukan secara terpisah sehingga aplikasi dapat membedakan kondisi server API dengan kondisi database MySQL.

Sebagai contoh:
- Ketika API dan MySQL berjalan normal, keduanya ditampilkan dengan status terhubung.
- Ketika MySQL dihentikan, API masih dapat diakses, tetapi status database ditampilkan sebagai terputus.
- Ketika MySQL dijalankan kembali, status database dapat kembali terhubung.

Dengan mekanisme tersebut, pengguna dapat mengetahui kondisi layanan tanpa harus memeriksa container Docker secara langsung.

## ✨ Fitur Utama

### 1. Pemeriksaan Status Server

- Memeriksa koneksi aplikasi dengan backend FastAPI.
- Menampilkan status koneksi API.
- Menampilkan waktu respons server.
- Menampilkan informasi waktu server.

### 2. Pemeriksaan Database

- Memeriksa koneksi backend dengan MySQL.
- Menampilkan status koneksi database secara terpisah dari API.
- Menampilkan versi MySQL ketika database berhasil terhubung.
- Menampilkan informasi kesalahan ketika database tidak dapat diakses.

### 3. Konfigurasi URL API

- Mengatur alamat backend melalui halaman pengaturan.
- Melakukan validasi URL sebelum disimpan.
- Menyimpan alamat API secara lokal menggunakan SharedPreferences.
- Menggunakan kembali alamat API yang telah disimpan ketika aplikasi dibuka kembali.

### 4. Pengaturan Tampilan

- Mengaktifkan mode terang dan gelap.
- Mengubah warna tema aplikasi.
- Mengatur target tabungan harian.
- Menyimpan pengaturan secara lokal.

### 5. Pengujian Otomatis

Menggunakan unit test untuk memeriksa beberapa kemungkinan respons backend, termasuk:
- Respons API berhasil.
- Database berhasil terhubung.
- Database tidak dapat terhubung.
- Respons HTTP selain kondisi normal.
- Penanganan kondisi kesalahan koneksi.

## 🛠️ Teknologi yang Digunakan

| Teknologi | Kegunaan |
|---|---|
| Flutter | Framework pengembangan aplikasi mobile |
| Dart | Bahasa pemrograman |
| Material Design | Komponen antarmuka aplikasi |
| HTTP | Komunikasi dengan REST API |
| SharedPreferences | Penyimpanan konfigurasi lokal |
| SQLite | Penyimpanan data lokal aplikasi |
| FastAPI | Backend penyedia layanan API |
| MySQL 8.4 | Database pada backend |
| Docker Compose | Menjalankan lingkungan backend |

## 📁 Struktur Folder

Berikut gambaran struktur direktori aplikasi mobile:

```text
mobile/
├── android/
├── ios/
├── lib/
│   ├── config/
│   │   └── api_config.dart
│   ├── pages/
│   │   ├── pengaturan_page.dart
│   │   └── status_server_page.dart
│   ├── services/
│   │   └── health_service.dart
│   ├── state/
│   │   └── pengaturan.dart
│   ├── main.dart
│   └── ...
├── test/
│   └── health_service_test.dart
├── pubspec.yaml
└── README.md
```

### Penjelasan Direktori

| Direktori/File | Keterangan |
|---|---|
| `android/` | Konfigurasi dan berkas khusus platform Android |
| `ios/` | Konfigurasi dan berkas khusus platform iOS |
| `lib/config/` | Konfigurasi aplikasi, termasuk URL API |
| `lib/pages/` | Halaman antarmuka aplikasi |
| `lib/services/` | Layanan komunikasi dengan backend |
| `lib/state/` | Pengelolaan state dan pengaturan aplikasi |
| `lib/main.dart` | Titik awal aplikasi Flutter |
| `test/` | Unit test aplikasi |
| `pubspec.yaml` | Konfigurasi proyek dan dependensi Flutter |

## 💻 Persyaratan Sistem

Sebelum menjalankan aplikasi, pastikan perangkat pengembangan telah memiliki:

- Flutter SDK.
- Dart SDK (sudah termasuk dalam Flutter SDK).
- Android SDK.
- Android Studio atau Visual Studio Code.
- Perangkat Android atau Android Emulator.
- Backend TabungKu Cloud yang sudah dijalankan.

Periksa instalasi Flutter:

```bash
flutter --version
```

Periksa konfigurasi lingkungan pengembangan:

```bash
flutter doctor
```

Pastikan tidak ada masalah pada komponen yang diperlukan untuk menjalankan aplikasi Android.

## ⚙️ Persiapan Proyek

Masuk ke direktori mobile:

```bash
cd mobile
```

Unduh seluruh dependensi proyek:

```bash
flutter pub get
```

Periksa apakah perangkat Android telah terdeteksi:

```bash
flutter devices
```

Jika menggunakan perangkat Android fisik, aktifkan USB Debugging dan hubungkan perangkat ke komputer.

## 🌐 Konfigurasi URL API

Aplikasi membutuhkan alamat backend agar dapat melakukan pemeriksaan koneksi server dan database.

Konfigurasi awal tersedia pada:

```text
lib/config/api_config.dart
```

Alamat default yang digunakan:

```dart
const defaultApiUrl = String.fromEnvironment(
  'API_URL',
  defaultValue: 'http://10.0.2.2:8000',
);
```

Alamat tersebut merupakan alamat khusus untuk mengakses localhost komputer dari Android Emulator.

### Konfigurasi Berdasarkan Perangkat

| Lingkungan | URL API |
|---|---|
| Android Emulator | `http://10.0.2.2:8000` |
| Android Fisik melalui USB Debugging | `http://127.0.0.1:8000` |
| Android Fisik melalui Wi-Fi | `http://IP_KOMPUTER:8000` |

**Catatan:** Untuk Android fisik melalui USB, gunakan port forwarding ADB agar perangkat dapat mengakses backend yang berjalan di komputer.

Jalankan:

```bash
adb reverse tcp:8000 tcp:8000
```

Setelah itu, gunakan:

```text
http://127.0.0.1:8000
```

Untuk Android melalui Wi-Fi, komputer dan perangkat Android harus berada pada jaringan yang sama. Gunakan alamat IP komputer yang dapat dijangkau perangkat dan pastikan firewall mengizinkan koneksi ke port 8000.

### Mengubah URL API Melalui Aplikasi

Pengguna juga dapat mengubah alamat API tanpa mengedit kode sumber.

Langkah-langkah:

1. Jalankan aplikasi TabungKu Cloud.
2. Buka halaman Pengaturan.
3. Cari bagian Alamat API.
4. Tekan bagian tersebut untuk membuka dialog konfigurasi.
5. Masukkan alamat backend yang sesuai.
6. Tekan Simpan.
7. Aplikasi akan menyimpan alamat API secara lokal.

Alamat API yang telah disimpan akan digunakan kembali ketika aplikasi dibuka berikutnya.

## ▶️ Menjalankan Aplikasi

Sebelum menjalankan Flutter, pastikan backend TabungKu Cloud sudah aktif.

Untuk menjalankan backend, buka terminal pada direktori utama `tabungku-cloud` dan jalankan:

```bash
docker compose up -d --build
```

Periksa container:

```bash
docker compose ps
```

Pastikan layanan API, MySQL, dan Adminer sudah berjalan.

Selanjutnya, kembali ke direktori `mobile`.

### 1. Siapkan koneksi perangkat

Untuk Android fisik melalui USB:

```bash
adb reverse tcp:8000 tcp:8000
```

### 2. Jalankan aplikasi

```bash
flutter run
```

Jika terdapat beberapa perangkat yang terhubung, pilih perangkat tujuan menggunakan:

```bash
flutter devices
```

Kemudian:

```bash
flutter run -d ID_PERANGKAT
```

Ganti `ID_PERANGKAT` dengan ID perangkat yang ditampilkan oleh Flutter.

### 3. Menjalankan dengan URL API tertentu

Jika ingin menjalankan aplikasi dengan URL API tertentu melalui konfigurasi build:

```bash
flutter run --dart-define=API_URL=http://10.0.2.2:8000
```

Sesuaikan alamat tersebut dengan lingkungan perangkat yang digunakan.

## 🧪 Pengujian Aplikasi

Pengujian dilakukan untuk memastikan aplikasi mampu berkomunikasi dengan backend dan mengenali kondisi database.

### 1. Pemeriksaan Kode

Jalankan analisis kode:

```bash
flutter analyze
```

Perintah ini digunakan untuk memeriksa kemungkinan kesalahan, peringatan, dan masalah pada kode Dart.

### 2. Menjalankan Unit Test

Jalankan:

```bash
flutter test
```

Unit test digunakan untuk memeriksa fungsi komunikasi API dan penanganan berbagai respons server.

Hasil pengujian pada pengembangan proyek:

```text
00:06 +8: All tests passed!
```

### 3. Pengujian Integrasi Backend

Pastikan backend sedang berjalan, kemudian lakukan pengujian berikut.

**Skenario A — API dan Database Terhubung**

Jalankan:

```bash
docker compose ps
```

Pastikan MySQL berada dalam kondisi sehat.

Buka aplikasi mobile dan masuk ke halaman Status Server.

Hasil yang diharapkan:
- API terhubung.
- Database terhubung.
- Versi MySQL berhasil ditampilkan.

**Skenario B — Database Tidak Terhubung**

Hentikan layanan MySQL:

```bash
docker compose stop mysql
```

Kemudian periksa halaman Status Server pada aplikasi.

Hasil yang diharapkan:
- API tetap terhubung.
- Database tidak terhubung.
- Informasi kesalahan database ditampilkan.

**Skenario C — Database Dijalankan Kembali**

Jalankan:

```bash
docker compose start mysql
```

Tunggu hingga MySQL kembali sehat, kemudian periksa ulang halaman Status Server.

Hasil yang diharapkan:
- API tetap terhubung.
- Database kembali terhubung.
- Informasi versi MySQL kembali ditampilkan.

## 📸 Dokumentasi Screenshot

Dokumentasi berikut merupakan hasil pengujian proyek TabungKu Cloud.

Seluruh screenshot disimpan pada direktori:

```text
../docs/screenshots/
```

### 1. Infrastruktur Backend

| Docker Compose | Swagger API | Adminer |
|:---:|:---:|:---:|
| ![Docker Containers](../docs/screenshots/01-docker-containers.png) | ![Swagger API](../docs/screenshots/02-swagger-api.png) | ![Adminer Database](../docs/screenshots/03-adminer-database.png) |
| `01-docker-containers.png` | `02-swagger-api.png` | `03-adminer-database.png` |

### 2. Pengujian Aplikasi Mobile

| Database Terhubung | Database Terputus |
|:---:|:---:|
| ![Mobile Database Connected](../docs/screenshots/04-mobile-database-connected.png) | ![Mobile Database Disconnected](../docs/screenshots/05-mobile-database-disconnected.png) |
| `04-mobile-database-connected.png` | `05-mobile-database-disconnected.png` |

Dokumentasi tersebut memperlihatkan bahwa aplikasi dapat mengenali perbedaan kondisi koneksi API dan database MySQL.

## 🔧 Troubleshooting

### 1. Aplikasi Tidak Dapat Terhubung ke API

Periksa beberapa hal berikut:

- Pastikan backend FastAPI sudah berjalan.
- Pastikan port 8000 dapat diakses.
- Periksa kembali alamat API pada halaman Pengaturan.
- Jika menggunakan Android fisik melalui USB, jalankan:

```bash
adb reverse tcp:8000 tcp:8000
```

### 2. API Terhubung tetapi Database Tidak

Periksa kondisi container MySQL:

```bash
docker compose ps
```

Periksa log MySQL:

```bash
docker compose logs mysql
```

Jika MySQL sedang berhenti, jalankan:

```bash
docker compose start mysql
```

### 3. Perangkat Android Tidak Terdeteksi

Periksa perangkat:

```bash
adb devices
```

Kemudian:

```bash
flutter devices
```

Pastikan USB Debugging telah diaktifkan dan perangkat memberikan izin koneksi USB Debugging.

### 4. Dependensi Bermasalah

Jalankan:

```bash
flutter clean
flutter pub get
```

Kemudian jalankan kembali aplikasi:

```bash
flutter run
```

### 5. Pemeriksaan Ulang Kode

Jalankan:

```bash
dart format lib test
flutter analyze
flutter test
```

## 📂 Bagian dari Proyek

Direktori mobile ini merupakan salah satu bagian dari proyek praktikum **TabungKu Cloud**.

Untuk dokumentasi lainnya, silakan kunjungi:

- **Backend:** `../backend/README.md`
- **Proyek TabungKu Cloud:** `../README.md`

Dokumentasi praktikum secara keseluruhan tersedia pada direktori induk.

---

**TabungKu Cloud — Mobile Application**  
Dikembangkan sebagai bagian dari Praktikum Pemrograman Mobile Pertemuan 8.
