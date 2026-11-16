# TabungKu Cloud — Mobile Application

Aplikasi **TabungKu Cloud Mobile** merupakan bagian dari proyek praktikum Pemrograman Mobile Pertemuan 8. Aplikasi ini dikembangkan menggunakan Flutter dan Dart dengan integrasi REST API dari backend FastAPI serta database MySQL.

Aplikasi berfungsi untuk menghubungkan antarmuka mobile dengan layanan backend, memeriksa status koneksi server, memantau koneksi database, serta mengelola beberapa pengaturan aplikasi secara lokal.

---

## 📌 Daftar Isi

- [1. Tentang Aplikasi](#-1-tentang-aplikasi)
- [2. Tujuan Pengembangan](#-2-tujuan-pengembangan)
- [3. Fitur Utama](#-3-fitur-utama)
- [4. Teknologi yang Digunakan](#-4-teknologi-yang-digunakan)
- [5. Arsitektur Aplikasi](#-5-arsitektur-aplikasi)
- [6. Struktur Folder](#-6-struktur-folder)
- [7. Penjelasan File Penting](#-7-penjelasan-file-penting)
- [8. Alur Kerja Health Check](#-8-alur-kerja-health-check)
- [9. Persiapan Lingkungan](#-9-persiapan-lingkungan)
- [10. Konfigurasi URL API](#-10-konfigurasi-url-api)
- [11. Menjalankan Backend](#-11-menjalankan-backend)
- [12. Menjalankan Aplikasi Mobile](#-12-menjalankan-aplikasi-mobile)
- [13. Pengujian Aplikasi](#-13-pengujian-aplikasi)
- [14. Dokumentasi Screenshot](#-14-dokumentasi-screenshot)
- [15. Troubleshooting](#-15-troubleshooting)
- [16. Bagian dari Proyek](#-16-bagian-dari-proyek)

---

## 📖 1. Tentang Aplikasi

TabungKu Cloud Mobile merupakan aplikasi Flutter yang terintegrasi dengan backend FastAPI dan database MySQL.

Pada praktikum ini, salah satu fungsi utama aplikasi adalah melakukan pemeriksaan kondisi layanan melalui endpoint `/health`.

Pemeriksaan dilakukan dengan membedakan dua komponen:

1. **API Server:** Memastikan aplikasi dapat berkomunikasi dengan backend FastAPI.
2. **Database:** Memastikan backend dapat terhubung dan menjalankan query pada database MySQL.

Pemisahan status tersebut memungkinkan aplikasi mengenali gangguan database tanpa langsung menganggap seluruh layanan API tidak tersedia.

Sebagai contoh, ketika MySQL dihentikan, backend FastAPI masih dapat menerima permintaan. Namun, pemeriksaan database akan gagal dan aplikasi menampilkan status database sebagai tidak terhubung.

Ketika MySQL dijalankan kembali, pemeriksaan dapat dilakukan ulang dan status database akan kembali normal.

## 🎯 2. Tujuan Pengembangan

Pengembangan aplikasi ini memiliki beberapa tujuan:

- Menerapkan komunikasi antara aplikasi Flutter dan REST API.
- Mengintegrasikan aplikasi mobile dengan backend FastAPI.
- Memahami proses koneksi backend dengan database MySQL.
- Menerapkan pemeriksaan status server dan database.
- Memahami penggunaan HTTP status code dalam komunikasi API.
- Mengimplementasikan penyimpanan pengaturan aplikasi secara lokal.
- Menerapkan pengujian otomatis pada layanan komunikasi API.

## ✨ 3. Fitur Utama

### 3.1. Pemeriksaan Status Server

Aplikasi menyediakan halaman khusus untuk memeriksa kondisi backend.

Fitur ini meliputi:

- Memeriksa koneksi ke API.
- Menampilkan status server.
- Menampilkan waktu server.
- Menampilkan waktu respons atau latency.
- Menyediakan fungsi pemeriksaan ulang.

### 3.2. Pemeriksaan Status Database

Aplikasi menampilkan kondisi database secara terpisah dari status API.

Informasi yang ditampilkan meliputi:

- Status koneksi database.
- Versi MySQL ketika berhasil terhubung.
- Informasi kesalahan ketika database mengalami gangguan.

### 3.3. Pengaturan URL API

Pengguna dapat mengubah alamat backend melalui halaman Pengaturan tanpa perlu mengubah kode sumber.

Fitur ini mencakup:

- Input alamat API.
- Validasi URL HTTP dan HTTPS.
- Penyimpanan URL menggunakan SharedPreferences.
- Penggunaan kembali URL yang tersimpan ketika aplikasi dibuka kembali.

### 3.4. Pengaturan Tampilan

Aplikasi menyediakan pengaturan tampilan yang disimpan secara lokal, meliputi:

- Mode terang dan gelap.
- Pilihan warna tema.
- Target tabungan harian.

### 3.5. Penyimpanan Lokal

Aplikasi memanfaatkan penyimpanan lokal untuk mempertahankan data dan preferensi tertentu sehingga tidak seluruh pengaturan harus diatur ulang ketika aplikasi dibuka kembali.

### 3.6. Pengujian Otomatis

Pengujian dilakukan menggunakan unit test untuk memeriksa layanan komunikasi API dalam beberapa kondisi respons, termasuk:

- Respons API berhasil.
- Database berhasil terhubung.
- Database tidak dapat terhubung.
- Respons HTTP selain kondisi normal.
- Penanganan kesalahan komunikasi.

---

## 🛠️ 4. Teknologi yang Digunakan

| Teknologi | Fungsi |
|---|---|
| Flutter | Framework pengembangan aplikasi mobile |
| Dart | Bahasa pemrograman aplikasi |
| Material Design | Komponen antarmuka pengguna |
| HTTP | Komunikasi aplikasi dengan REST API |
| SharedPreferences | Penyimpanan preferensi dan URL API secara lokal |
| SQLite | Penyimpanan data lokal aplikasi |
| FastAPI | Framework backend REST API |
| MySQL 8.4 | Database backend |
| Docker Compose | Pengelolaan layanan backend |

---

## 🏗️ 5. Arsitektur Aplikasi

TabungKu Cloud menggunakan arsitektur client-server. Aplikasi Flutter bertindak sebagai client, FastAPI sebagai backend, dan MySQL sebagai database.

```text
┌─────────────────────────────────────┐
│          Flutter Mobile             │
│                                     │
│  ┌───────────────────────────────┐  │
│  │          User Interface       │  │
│  │                               │  │
│  │  Pengaturan                   │  │
│  │  Status Server                │  │
│  └───────────────┬───────────────┘  │
│                  │                  │
│  ┌───────────────▼───────────────┐  │
│  │          Services             │  │
│  │                               │  │
│  │       Health Service          │  │
│  └───────────────┬───────────────┘  │
└──────────────────┼──────────────────┘
                   │
                   │ HTTP GET /health
                   ▼
┌─────────────────────────────────────┐
│            FastAPI Backend          │
│                                     │
│  ┌───────────────────────────────┐  │
│  │          main.py              │  │
│  │                               │  │
│  │       Endpoint /health        │  │
│  └───────────────┬───────────────┘  │
│                  │                  │
│  ┌───────────────▼───────────────┐  │
│  │       SQLAlchemy Engine       │  │
│  └───────────────┬───────────────┘  │
└──────────────────┼──────────────────┘
                   │
                   │ SQL Query
                   ▼
┌─────────────────────────────────────┐
│              MySQL 8.4              │
│                                     │
│          Database TabungKu          │
└─────────────────────────────────────┘
```

### Penjelasan Arsitektur

1. Pengguna membuka halaman Status Server pada aplikasi Flutter.
2. Flutter memanggil layanan `HealthService`.
3. Layanan mengirim permintaan HTTP GET ke endpoint `/health`.
4. FastAPI menerima permintaan dan memeriksa koneksi database.
5. SQLAlchemy menjalankan query ke MySQL.
6. Backend mengembalikan respons JSON.
7. Flutter membaca respons dan memperbarui tampilan status API serta database.

**Penting:** Flutter tidak terhubung langsung ke database MySQL. Seluruh komunikasi database dilakukan melalui backend FastAPI.

---

## 📁 6. Struktur Folder

Berikut gambaran struktur direktori utama aplikasi mobile:

```text
mobile/
├── android/
├── ios/
├── lib/
│   ├── config/
│   │   └── api_config.dart
│   │
│   ├── pages/
│   │   ├── pengaturan_page.dart
│   │   └── status_server_page.dart
│   │
│   ├── services/
│   │   └── health_service.dart
│   │
│   ├── state/
│   │   └── pengaturan.dart
│   │
│   ├── main.dart
│   └── ...
│
├── test/
│   └── health_service_test.dart
│
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

### Fungsi Direktori

| Direktori/File | Fungsi |
|---|---|
| `android/` | Konfigurasi dan kode khusus platform Android |
| `ios/` | Konfigurasi dan kode khusus platform iOS |
| `lib/` | Menyimpan kode utama aplikasi Flutter |
| `lib/config/` | Konfigurasi aplikasi |
| `lib/pages/` | Halaman antarmuka aplikasi |
| `lib/services/` | Layanan komunikasi dengan backend |
| `lib/state/` | Pengelolaan state dan pengaturan aplikasi |
| `test/` | Menyimpan unit test |
| `pubspec.yaml` | Konfigurasi proyek dan dependensi |
| `pubspec.lock` | Mengunci versi dependensi yang digunakan |
| `README.md` | Dokumentasi aplikasi mobile |

---

## 🧩 7. Penjelasan File Penting

### 7.1. `lib/main.dart`

File `main.dart` merupakan titik awal eksekusi aplikasi Flutter.

Fungsi utamanya meliputi:

- Memuat pengaturan yang tersimpan secara lokal.
- Membuat instance pengaturan aplikasi.
- Menjalankan aplikasi menggunakan `runApp()`.
- Menginisialisasi `MaterialApp`.
- Mengatur tema dan navigasi halaman.

Secara umum, proses awal aplikasi dimulai dari fungsi `main()`.

Ketika aplikasi dijalankan, pengaturan lokal dimuat terlebih dahulu sebelum tampilan utama ditampilkan.

### 7.2. `lib/config/api_config.dart`

File ini digunakan untuk menyimpan konfigurasi dasar alamat API.

Contoh implementasi:

```dart
const defaultApiUrl = String.fromEnvironment(
  'API_URL',
  defaultValue: 'http://10.0.2.2:8000',
);

const batasWaktu = Duration(seconds: 10);
```

**Penjelasan kode:**

| Kode | Fungsi |
|---|---|
| `defaultApiUrl` | Menentukan alamat API default |
| `String.fromEnvironment()` | Membaca nilai konfigurasi dari Dart environment declaration |
| `API_URL` | Nama variabel konfigurasi yang dapat diberikan melalui `--dart-define` |
| `defaultValue` | Nilai yang digunakan ketika `API_URL` tidak diberikan |
| `batasWaktu` | Durasi batas waktu komunikasi HTTP |

Alamat `10.0.2.2` digunakan untuk mengakses localhost komputer dari Android Emulator.

Untuk perangkat Android fisik, alamat API dapat diubah melalui halaman Pengaturan.

### 7.3. `lib/services/health_service.dart`

File ini bertanggung jawab menangani komunikasi antara aplikasi Flutter dan endpoint health check pada backend.

Tanggung jawab utamanya:

- Mengirim HTTP GET ke endpoint `/health`.
- Menentukan apakah API dapat dijangkau.
- Membaca respons JSON.
- Mengidentifikasi status database.
- Mengambil versi MySQL.
- Mengukur waktu respons.
- Menangani respons HTTP 503.
- Menangani kesalahan komunikasi dan timeout.

File service memisahkan proses komunikasi jaringan dari tampilan aplikasi.

Dengan demikian, halaman Status Server tidak perlu menulis seluruh logika HTTP secara langsung.

### 7.4. `lib/pages/status_server_page.dart`

File ini merupakan halaman antarmuka untuk menampilkan kondisi backend.

Informasi yang ditampilkan antara lain:

- Status API.
- Status database.
- Versi MySQL.
- Waktu server.
- Latency atau waktu respons.
- Detail kesalahan database.
- Alamat API yang sedang digunakan.

Halaman ini memanfaatkan fungsi pada `health_service.dart` untuk mendapatkan informasi dari backend.

Pengguna juga dapat melakukan pemeriksaan ulang ketika ingin memperbarui status koneksi.

### 7.5. `lib/state/pengaturan.dart`

File ini digunakan untuk mengelola state dan preferensi aplikasi.

Pengaturan yang dikelola meliputi:

- Mode tampilan.
- Indeks warna tema.
- Target tabungan harian.
- Alamat API.

Pengelolaan state dilakukan menggunakan `ChangeNotifier`.

Ketika suatu pengaturan berubah, `notifyListeners()` digunakan untuk memberi tahu widget yang mendengarkan perubahan tersebut.

File ini juga menggunakan SharedPreferences untuk menyimpan beberapa preferensi secara lokal.

Salah satu fungsi penting adalah validasi dan penyimpanan URL API.

### 7.6. `lib/pages/pengaturan_page.dart`

File ini menampilkan halaman pengaturan aplikasi.

Fitur yang tersedia:

- Mengaktifkan mode terang atau gelap.
- Mengubah warna tema.
- Mengatur target tabungan harian.
- Mengubah URL API.
- Membuka halaman Status Server.

Pengaturan URL API menggunakan dialog yang memiliki validasi input.

Dialog tersebut menggunakan `TextEditingController` untuk mengelola teks URL dan `GlobalKey<FormState>` untuk memeriksa validasi form.

Controller dikelola oleh lifecycle widget dialog sehingga dapat di-dispose ketika widget sudah tidak digunakan.

### 7.7. `test/health_service_test.dart`

File ini menyimpan unit test untuk layanan komunikasi health check.

Pengujian menggunakan HTTP MockClient sehingga respons server dapat disimulasikan tanpa harus selalu mengirim permintaan ke backend yang sebenarnya.

Tujuannya adalah memeriksa apakah layanan dapat menangani berbagai respons dengan benar.

---

## 🔄 8. Alur Kerja Health Check

Pemeriksaan kondisi backend dilakukan melalui beberapa tahapan.

### 8.1. Permintaan dari Flutter

Ketika pengguna membuka halaman Status Server, aplikasi mengirim permintaan:

```http
GET /health
```

Contoh alamat lengkap:

```text
http://127.0.0.1:8000/health
```

### 8.2. Pemeriksaan pada Backend

FastAPI menerima permintaan tersebut, kemudian mencoba mengakses database MySQL melalui SQLAlchemy.

Backend menjalankan query:

```sql
SELECT VERSION();
```

Query tersebut digunakan untuk mendapatkan informasi versi MySQL sekaligus memastikan database dapat menjalankan perintah SQL.

### 8.3. Respons Backend

Apabila pemeriksaan berhasil, backend mengembalikan HTTP 200.

Apabila pemeriksaan database gagal, backend mengembalikan HTTP 503.

### 8.4. Tampilan pada Flutter

Flutter membaca respons backend dan menampilkan status masing-masing komponen.

| Kondisi | Status API | Status Database |
|---|---|---|
| API dan MySQL aktif | Terhubung | Terhubung |
| API aktif, MySQL berhenti | Terhubung | Terputus |
| API tidak dapat dijangkau | Tidak terhubung | Tidak dapat dipastikan |

Pemisahan status ini penting agar gangguan database tidak langsung dianggap sebagai gangguan jaringan API.

---

## 💻 9. Persiapan Lingkungan

Sebelum menjalankan aplikasi, pastikan perangkat pengembangan memiliki:

- Flutter SDK.
- Dart SDK.
- Android SDK.
- Android Studio atau Visual Studio Code.
- Docker dan Docker Compose untuk backend.
- Perangkat Android atau Android Emulator.

### Memeriksa Flutter

```bash
flutter --version
```

### Memeriksa konfigurasi pengembangan

```bash
flutter doctor
```

### Memeriksa perangkat

```bash
flutter devices
```

Pastikan perangkat Android sudah terdeteksi sebelum melanjutkan.

---

## 🌐 10. Konfigurasi URL API

Aplikasi membutuhkan alamat backend agar dapat melakukan pemeriksaan server dan database.

Konfigurasi default berada di:

```text
lib/config/api_config.dart
```

### 10.1. Android Emulator

Gunakan:

```text
http://10.0.2.2:8000
```

Alamat tersebut merupakan alamat khusus Android Emulator untuk mengakses localhost komputer host.

### 10.2. Android Fisik melalui USB

Jika menggunakan perangkat Android fisik yang terhubung melalui USB Debugging, gunakan port forwarding ADB.

Jalankan:

```bash
adb reverse tcp:8000 tcp:8000
```

Kemudian atur URL API menjadi:

```text
http://127.0.0.1:8000
```

Perintah `adb reverse` meneruskan koneksi dari port 8000 perangkat Android ke port 8000 komputer host.

Dengan demikian, aplikasi pada HP dapat mengakses backend yang berjalan di komputer.

### 10.3. Android Fisik melalui Wi-Fi

Jika perangkat Android dan komputer berada dalam jaringan Wi-Fi yang sama, gunakan alamat IP komputer yang dapat dijangkau perangkat.

Contoh:

```text
http://IP_KOMPUTER:8000
```

Pastikan firewall mengizinkan koneksi ke port 8000.

### 10.4. Mengubah URL melalui Aplikasi

URL API juga dapat diubah langsung melalui halaman Pengaturan.

Langkah-langkah:

1. Buka aplikasi TabungKu Cloud.
2. Masuk ke halaman Pengaturan.
3. Pilih bagian Alamat API.
4. Masukkan alamat backend.
5. Tekan Simpan.
6. Aplikasi akan memvalidasi alamat.
7. URL yang valid akan disimpan secara lokal.

Alamat tersebut akan digunakan kembali ketika aplikasi dibuka pada kesempatan berikutnya.

---

## 🐳 11. Menjalankan Backend

Aplikasi mobile membutuhkan backend FastAPI dan database MySQL yang aktif.

Backend dijalankan menggunakan Docker Compose dari direktori utama `tabungku-cloud`.

### 11.1. Masuk ke Direktori Proyek

```bash
cd tabungku-cloud
```

### 11.2. Menjalankan Seluruh Layanan

Gunakan perintah:

```bash
docker compose up -d
```

Perintah tersebut menjalankan seluruh service yang didefinisikan dalam `docker-compose.yml`.

Jika ingin membangun ulang image sekaligus menjalankan layanan:

```bash
docker compose up -d --build
```

### 11.3. Memeriksa Container

```bash
docker compose ps
```

Pastikan service berikut berjalan:

| Service | Port | Fungsi |
|---|---|---|
| MySQL | `3307:3306` | Database |
| FastAPI | `8000:8000` | Backend API |
| Adminer | `8081:8080` | Pengelolaan database |

Tunggu hingga MySQL berada dalam kondisi `healthy`.

### 11.4. Menggunakan Alias Docker Compose

Untuk mempermudah pengelolaan container melalui Zsh, dapat digunakan alias berikut.

Tambahkan ke file:

```bash
code ~/.zshrc
```

Isi konfigurasi:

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

| Alias | Perintah | Fungsi |
|---|---|---|
| `dcu` | `docker compose up -d` | Menjalankan seluruh layanan |
| `dcub` | `docker compose up -d --build` | Build ulang dan menjalankan layanan |
| `dcd` | `docker compose down` | Menghapus container dan network |
| `dcs` | `docker compose stop` | Menghentikan seluruh layanan |
| `dcstart` | `docker compose start` | Menjalankan kembali container |
| `dcr` | `docker compose restart` | Memulai ulang seluruh layanan |
| `dcp` | `docker compose ps` | Memeriksa status container |
| `dcl` | `docker compose logs -f` | Melihat log seluruh layanan |

**Catatan penting:**

- Alias bersifat opsional dan hanya tersedia setelah ditambahkan ke konfigurasi Zsh.
- Perintah harus dijalankan dari direktori yang memiliki `docker-compose.yml`.
- `dcs` digunakan untuk menghentikan layanan sementara tanpa menghapus container.
- `dcd` menghapus container dan network, tetapi tidak menghapus named volume database.
- Hindari `docker compose down -v` karena dapat menghapus volume dan data MySQL.

---

## ▶️ 12. Menjalankan Aplikasi Mobile

Setelah backend berhasil dijalankan, lanjutkan dengan persiapan aplikasi Flutter.

### 12.1. Masuk ke Direktori Mobile

```bash
cd mobile
```

### 12.2. Mengunduh Dependensi

```bash
flutter pub get
```

Perintah tersebut mengunduh library yang didefinisikan dalam `pubspec.yaml`.

### 12.3. Menyiapkan Perangkat Android

Periksa perangkat:

```bash
flutter devices
```

Untuk Android fisik melalui USB, jalankan port forwarding:

```bash
adb reverse tcp:8000 tcp:8000
```

### 12.4. Menjalankan Aplikasi

```bash
flutter run
```

Jika terdapat beberapa perangkat:

```bash
flutter run -d ID_PERANGKAT
```

Ganti `ID_PERANGKAT` dengan ID perangkat yang muncul pada hasil `flutter devices`.

### 12.5. Menjalankan dengan URL API Tertentu

Konfigurasi API juga dapat diberikan ketika menjalankan aplikasi:

```bash
flutter run --dart-define=API_URL=http://10.0.2.2:8000
```

Sesuaikan URL dengan lingkungan perangkat yang digunakan.

---

## 🧪 13. Pengujian Aplikasi

Pengujian dilakukan untuk memastikan kode aplikasi berjalan dengan baik dan komunikasi dengan backend dapat dilakukan.

### 13.1. Format Kode

Jalankan:

```bash
dart format lib test
```

Perintah ini merapikan format kode Dart agar konsisten dan mudah dibaca.

### 13.2. Analisis Kode

Jalankan:

```bash
flutter analyze
```

Perintah ini memeriksa kode untuk menemukan kesalahan dan peringatan yang dapat memengaruhi kualitas aplikasi.

Hasil pemeriksaan pada pengembangan proyek:

```text
No issues found!
```

### 13.3. Menjalankan Unit Test

Jalankan:

```bash
flutter test
```

Unit test digunakan untuk memeriksa layanan health check menggunakan respons HTTP yang disimulasikan.

Hasil pengujian pada pengembangan proyek:

```text
00:06 +8: All tests passed!
```

### 13.4. Pengujian Integrasi Backend

Pengujian integrasi dilakukan dengan menghubungkan aplikasi mobile ke backend yang berjalan pada Docker Compose.

**Skenario A — API dan Database Terhubung**

Pastikan seluruh layanan berjalan:

```bash
docker compose ps
```

Buka aplikasi dan masuk ke halaman Status Server.

Hasil yang diharapkan:

- API berstatus terhubung.
- Database berstatus terhubung.
- Versi MySQL ditampilkan.

**Skenario B — Database Dihentikan**

Hentikan MySQL:

```bash
docker compose stop mysql
```

Kemudian periksa kembali halaman Status Server pada HP.

Hasil yang diharapkan:

- API tetap terhubung.
- Database berstatus terputus.
- Informasi kesalahan database ditampilkan.

**Skenario C — Database Dijalankan Kembali**

Jalankan:

```bash
docker compose start mysql
```

Tunggu sampai MySQL kembali dalam kondisi `healthy`.

Lakukan pemeriksaan ulang pada aplikasi.

Hasil yang diharapkan:

- API tetap terhubung.
- Database kembali terhubung.
- Versi MySQL kembali ditampilkan.

---

## 📸 14. Dokumentasi Screenshot

Seluruh dokumentasi screenshot praktikum disimpan pada direktori:

```text
../docs/screenshots/
```

### 14.1. Infrastruktur Backend

| Docker Containers | Swagger API | Adminer |
|:---:|:---:|:---:|
| ![Docker Containers](../docs/screenshots/01-docker-containers.png) | ![Swagger API](../docs/screenshots/02-swagger-api.png) | ![Adminer Database](../docs/screenshots/03-adminer-database.png) |
| `01-docker-containers.png` | `02-swagger-api.png` | `03-adminer-database.png` |

**Keterangan:**

- **Docker Containers:** Menampilkan container MySQL, API, dan Adminer.
- **Swagger API:** Menampilkan dokumentasi endpoint FastAPI.
- **Adminer:** Menampilkan antarmuka pengelolaan database MySQL.

### 14.2. Pengujian Aplikasi Mobile

| Database Connected | Database Disconnected |
|:---:|:---:|
| ![Database Connected](../docs/screenshots/04-mobile-database-connected.png) | ![Database Disconnected](../docs/screenshots/05-mobile-database-disconnected.png) |
| `04-mobile-database-connected.png` | `05-mobile-database-disconnected.png` |

**Keterangan:**

- **Database Connected:** API dan database berhasil terhubung.
- **Database Disconnected:** API tetap terhubung, tetapi database MySQL tidak dapat diakses.

Dokumentasi tersebut memperlihatkan bahwa aplikasi dapat membedakan kondisi API dan database secara terpisah.

---

## 🔧 15. Troubleshooting

### 15.1. Aplikasi Tidak Dapat Terhubung ke API

Periksa apakah backend sudah berjalan:

```bash
docker compose ps
```

Jika menggunakan Android fisik melalui USB, pastikan port forwarding telah dijalankan:

```bash
adb reverse tcp:8000 tcp:8000
```

Periksa juga URL API pada halaman Pengaturan.

### 15.2. API Terhubung tetapi Database Tidak

Periksa status MySQL:

```bash
docker compose ps
```

Periksa log database:

```bash
docker compose logs mysql
```

Jika MySQL berhenti, jalankan:

```bash
docker compose start mysql
```

### 15.3. Perangkat Android Tidak Terdeteksi

Periksa perangkat menggunakan:

```bash
adb devices
```

Kemudian:

```bash
flutter devices
```

Pastikan USB Debugging telah diaktifkan dan perangkat telah memberikan izin koneksi.

### 15.4. Dependensi Flutter Bermasalah

Jalankan:

```bash
flutter clean
flutter pub get
```

Kemudian jalankan kembali:

```bash
flutter run
```

### 15.5. Pemeriksaan Ulang Kode

Jalankan:

```bash
dart format lib test
flutter analyze
flutter test
```

Pastikan analisis kode dan unit test berhasil sebelum melanjutkan pengembangan.

---

## 📂 16. Bagian dari Proyek

Direktori mobile ini merupakan salah satu komponen dari proyek praktikum **TabungKu Cloud**.

Untuk mempelajari komponen lainnya, kunjungi dokumentasi berikut:

| Komponen | Dokumentasi |
|---|---|
| Backend API | [`../backend/README.md`](../backend/README.md) |
| Proyek TabungKu Cloud | [`../README.md`](../README.md) |

Dokumentasi praktikum secara keseluruhan tersedia pada direktori induk.

---

**TabungKu Cloud — Mobile Application**

Dikembangkan menggunakan Flutter dan Dart sebagai bagian dari Praktikum Pemrograman Mobile Pertemuan 8.