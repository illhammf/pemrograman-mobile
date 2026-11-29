# Praktikum Pemrograman Mobile — Pertemuan 9

# REST API CRUD dengan FastAPI, SQLAlchemy, dan Alembic

Repository ini berisi dokumentasi dan hasil pengerjaan Praktikum Pemrograman Mobile Pertemuan 9. Praktikum berfokus pada pengembangan REST API menggunakan FastAPI, pemetaan database dengan SQLAlchemy 2, pengelolaan migrasi menggunakan Alembic, validasi data dengan Pydantic, serta pembuatan lapisan layanan API pada Flutter.

Project implementasi yang digunakan dalam praktikum ini adalah **TabungKu Cloud**, yaitu aplikasi pengelolaan kegiatan, pemasukan, dan pengeluaran.

## 1. Informasi Praktikum

| Informasi | Keterangan |
|---|---|
| Mata Kuliah | Pemrograman Mobile |
| Pertemuan | 9 |
| Materi | REST API CRUD dengan FastAPI, SQLAlchemy, dan Alembic |
| Durasi | 150 menit |
| Level | Lanjut |
| Bentuk Kerja | Individu |
| Prasyarat | Pertemuan 8 (stack Docker Compose berjalan) |
| Project | TabungKu Cloud |

## 2. Tujuan Pembelajaran

Setelah menyelesaikan praktikum ini, mahasiswa diharapkan mampu:

1. Merancang endpoint REST berdasarkan resource, method HTTP, URL, kode status, dan format JSON.
2. Memetakan tabel database menjadi kelas Python menggunakan SQLAlchemy 2.
3. Mengelola perubahan skema database menggunakan migrasi Alembic.
4. Memvalidasi data masuk dan aturan bisnis menggunakan Pydantic.
5. Membuat endpoint CRUD lengkap dengan filter, pagination, PUT, dan PATCH serta mengujinya melalui Swagger UI.
6. Membuat lapisan layanan API di Flutter yang dapat diuji tanpa harus terhubung ke server.

## 3. Alat dan Bahan

- Hasil pengerjaan Pertemuan 8 atau snapshot project sebelumnya.
- Flutter SDK dan Dart SDK.
- Python.
- FastAPI.
- SQLAlchemy 2.
- Pydantic.
- Alembic.
- MySQL.
- Docker dan Docker Compose.
- Browser untuk mengakses Swagger UI dan Adminer.
- Visual Studio Code atau editor kode lainnya.

## 4. Materi Praktikum

### A. Session dan Base

Mempelajari pengelolaan koneksi database menggunakan SQLAlchemy.

Komponen utama:

- `create_engine` untuk membuat koneksi database.
- `SessionLocal` untuk membuat session.
- `DeclarativeBase` sebagai kelas induk model ORM.
- `get_db` sebagai dependency FastAPI untuk menyediakan satu session pada setiap request.

Session akan ditutup setelah request selesai, termasuk ketika terjadi kesalahan.

### B. Model Kegiatan

Membuat model `Kegiatan` menggunakan SQLAlchemy 2 dengan pendekatan typed declarative mapping.

Model menggunakan tipe data:

| Kolom | Tipe |
|---|---|
| id | Integer |
| judul | String(100) |
| tanggal | Date |
| selesai | Boolean |
| tipe | Enum |
| nominal | Integer |
| kategori | String(30) |
| created_at | DateTime |
| updated_at | DateTime |

Jenis kegiatan yang digunakan:

- `tanpa`
- `pemasukan`
- `pengeluaran`

Kolom tanggal menggunakan tipe `DATE` dan indeks agar proses pencarian berdasarkan tanggal dapat dilakukan dengan lebih efisien.

### C. Migrasi Database dengan Alembic

Mempelajari pengelolaan perubahan skema database menggunakan sistem revisi.

Migrasi pertama menggunakan revisi:

```text
0001_buat_tabel_kegiatan.py
```

Perintah yang dipelajari:

```bash
# Menjalankan migrasi terbaru
alembic upgrade head

# Memeriksa revisi aktif
alembic current

# Memeriksa perbedaan model dan database
alembic check

# Membuat revisi otomatis
alembic revision --autogenerate -m "pesan"
```

Alembic memastikan perubahan skema database dapat dikelola melalui berkas revisi dan diterapkan secara konsisten.

### D. Skema Pydantic dan Aturan Bisnis

Menggunakan Pydantic untuk memvalidasi data masuk dan membentuk data keluaran.

Skema utama:

- `KegiatanBase`
- `KegiatanInput`
- `KegiatanPatch`
- `KegiatanOut`

Aturan bisnis yang diterapkan:

1. Judul kegiatan tidak boleh kosong.
2. Nominal tidak boleh negatif.
3. Nominal pemasukan dan pengeluaran wajib lebih dari nol.
4. Kategori pemasukan dinormalisasi menjadi `-`.
5. Kategori pengeluaran harus termasuk kategori yang diperbolehkan.
6. Kegiatan bertipe `tanpa` tidak memerlukan nominal transaksi.

Data yang tidak valid akan menghasilkan respons HTTP `422 Unprocessable Entity`.

### E. Router CRUD

Menerapkan endpoint REST API menggunakan FastAPI dan APIRouter.

Operasi yang dikembangkan:

| Method | Endpoint | Fungsi |
|---|---|---|
| GET | `/kegiatan` | Mengambil daftar kegiatan |
| GET | `/kegiatan/{id}` | Mengambil detail kegiatan |
| POST | `/kegiatan` | Menambahkan kegiatan |
| PUT | `/kegiatan/{id}` | Mengganti seluruh data |
| PATCH | `/kegiatan/{id}` | Mengubah sebagian data |
| DELETE | `/kegiatan/{id}` | Menghapus kegiatan |

Endpoint GET `/kegiatan` mendukung filter tanggal, tipe, pencarian judul, limit, dan offset.

PATCH juga melakukan validasi ulang terhadap gabungan data lama dan data yang diubah agar aturan bisnis tetap terjaga.

### F. Pengujian Menggunakan Swagger UI

Pengujian dilakukan melalui:

```text
http://localhost:8000/docs
```

Skenario pengujian berdasarkan modul:

| No. | Skenario | Hasil yang Diharapkan |
|---:|---|---|
| 1 | POST pengeluaran Rp15.000 kategori Makan | 201 dan respons berisi ID serta created_at |
| 2 | POST pemasukan dengan kategori Makan | 201 dan kategori menjadi `-` |
| 3 | POST dengan judul berisi spasi | 422, judul wajib diisi |
| 4 | POST pengeluaran dengan kategori Jajan | 422, kategori tidak valid |
| 5 | PATCH status selesai | 200, hanya status dan updated_at berubah |
| 6 | PATCH nominal menjadi 0 | 422, data tidak berubah |
| 7 | GET dengan filter tanggal dan limit 1 | 200 dan header x-total-count sesuai |
| 8 | DELETE kegiatan ID 2, kemudian GET ID 2 | 204, kemudian 404 |

### G. Lapisan API di Flutter

Modul memperkenalkan lapisan komunikasi API pada Flutter sebagai persiapan integrasi dengan backend.

Komponen yang dipelajari:

- Konversi model kegiatan menggunakan `toJson()` dan `fromJson()`.
- `ApiException` untuk menangani respons kesalahan FastAPI.
- `KegiatanApi` untuk mengelola komunikasi HTTP.
- `http.Client` untuk melakukan request.
- `MockClient` untuk menguji layanan API tanpa server.

Method yang direncanakan pada `KegiatanApi`:

- `daftar()`
- `tambah()`
- `ubah()`
- `setSelesai()`
- `hapus()`

**Catatan:** Sesuai modul, UI Flutter pada pertemuan ini belum diubah dan masih menggunakan SQLite. Lapisan API disiapkan untuk digunakan pada pertemuan berikutnya.

## 5. Implementasi Project

Project implementasi praktikum menggunakan TabungKu Cloud.

Lokasi:

```text
praktikum/tabungku-cloud/
```

Dokumentasi project:

- [README TabungKu Cloud](praktikum/tabungku-cloud/README.md)
- [README Backend](praktikum/tabungku-cloud/backend/README.md)

### Teknologi Implementasi

| Bagian | Teknologi |
|---|---|
| Mobile | Flutter dan Dart |
| Backend | FastAPI dan Python |
| ORM | SQLAlchemy 2 |
| Validasi | Pydantic |
| Migrasi | Alembic |
| Database | MySQL 8.4 |
| Container | Docker Compose |
| API Documentation | Swagger UI |

### Menjalankan Project

Masuk ke direktori project:

```bash
cd praktikum/tabungku-cloud
```

Build dan jalankan container:

```bash
docker compose up -d --build
```

Periksa status container:

```bash
docker compose ps
```

Akses layanan:

| Layanan | Alamat |
|---|---|
| FastAPI | http://localhost:8000 |
| Swagger UI | http://localhost:8000/docs |
| ReDoc | http://localhost:8000/redoc |
| Adminer | http://localhost:8081 |

## 6. Dokumentasi Hasil Pengujian

Seluruh sembilan pemeriksaan CRUD telah dilakukan melalui Swagger UI.

### Rekapitulasi Pengujian

| No. | Pengujian | HTTP Status | Hasil |
|---:|---|---|---|
| 1 | POST kegiatan pengeluaran | 201 | PASS |
| 2 | POST pemasukan dengan kategori Makan | 201 | PASS |
| 3 | POST judul berisi spasi | 422 | PASS |
| 4 | POST kategori pengeluaran tidak valid | 422 | PASS |
| 5 | PATCH mengubah status selesai | 200 | PASS |
| 6 | PATCH nominal tidak valid | 422 | PASS |
| 7 | GET filter tanggal dan pagination | 200 | PASS |
| 8 | DELETE kegiatan | 204 | PASS |
| 9 | Verifikasi DELETE | 404 | PASS |

### Bukti Screenshot

Seluruh screenshot disimpan di:

```text
praktikum/tabungku-cloud/backend/screenshots-per9/
```

#### Pengujian 1 — POST Kegiatan Pengeluaran

![Pengujian 1](praktikum/tabungku-cloud/backend/screenshots-per9/Pengujian%201%20%E2%80%94%20POST%20kegiatan%20pengeluaran.png)

#### Pengujian 2 — POST Pemasukan dengan Kategori Makan

![Pengujian 2](praktikum/tabungku-cloud/backend/screenshots-per9/Pengujian%202%20%E2%80%94%20POST%20pemasukan%20dengan%20kategori%20Makan.png)

#### Pengujian 3 — POST Judul Berisi Spasi

![Pengujian 3](praktikum/tabungku-cloud/backend/screenshots-per9/Pengujian%203%20%E2%80%94%20POST%20dengan%20judul%20berisi%20spasi.png)

#### Pengujian 4 — POST Kategori Tidak Valid

![Pengujian 4](praktikum/tabungku-cloud/backend/screenshots-per9/Pengujian%204%20%E2%80%94%20POST%20pengeluaran%20dengan%20kategori%20tidak%20valid.png)

#### Pengujian 5 — PATCH Status Selesai

![Pengujian 5](praktikum/tabungku-cloud/backend/screenshots-per9/Pengujian%205%20%E2%80%94%20PATCH%20mengubah%20status%20selesai.png)

#### Pengujian 6 — PATCH Nominal Tidak Valid

![Pengujian 6](praktikum/tabungku-cloud/backend/screenshots-per9/Pengujian%206%20%E2%80%94%20PATCH%20nominal%20tidak%20valid.png)

#### Pengujian 7 — GET Filter dan Pagination

![Pengujian 7](praktikum/tabungku-cloud/backend/screenshots-per9/Pengujian%207%20%E2%80%94%20GET%20daftar%20kegiatan%20dengan%20filter%20dan%20pagination.png)

#### Pengujian 8 — DELETE Kegiatan

![Pengujian 8](praktikum/tabungku-cloud/backend/screenshots-per9/Pengujian%208%20%E2%80%94%20DELETE%20kegiatan.png)

#### Pengujian 9 — Verifikasi DELETE

![Pengujian 9](praktikum/tabungku-cloud/backend/screenshots-per9/Pengujian%209%20%E2%80%94%20Verifikasi%20DELETE%20berhasil%20sepenuhnya.png)

## 7. Latihan Mandiri

Modul memberikan empat latihan mandiri:

| No. | Latihan | Status |
|---:|---|---|
| 1 | Menambahkan filter `selesai` pada GET `/kegiatan` | Belum dikerjakan |
| 2 | Menambahkan parameter `urut` dengan nilai terbaru/terlama | Belum dikerjakan |
| 3 | Membuat revisi Alembic `0001b` untuk menambahkan kolom `catatan` | Belum dikerjakan |
| 4 | Menjelaskan respons ketika format tanggal tidak valid | Belum dikerjakan |

Pengerjaan latihan mandiri dilakukan secara terpisah pada:

```text
tugas/
```

## 8. Tugas Praktikum

Tugas utama pertemuan ini adalah melengkapi API dengan endpoint laporan dan membuat pembungkusnya di Flutter.

### A. Endpoint Laporan Harian

```http
GET /laporan/harian?tanggal=YYYY-MM-DD
```

Endpoint mengembalikan informasi:

- `jumlah_kegiatan`
- `selesai`
- `pemasukan`
- `pengeluaran`
- `tabungan`
- `tanggal`
- `per_kategori`

Perhitungan harus dilakukan menggunakan query SQL seperti COUNT, SUM, CASE WHEN, COALESCE, dan GROUP BY.

### B. Endpoint Laporan Rentang

```http
GET /laporan/rentang?mulai=YYYY-MM-DD&sampai=YYYY-MM-DD
```

Ketentuan:

- Menghasilkan ringkasan setiap hari dalam rentang.
- Tetap menyertakan hari tanpa kegiatan dengan nilai nol.
- Menggunakan satu query GROUP BY tanggal.
- Menolak rentang tanggal terbalik.
- Menolak rentang lebih dari 31 hari.
- Menggunakan HTTP 400 untuk rentang yang tidak valid.

### C. Skenario Data Pengujian

Hasil laporan untuk skenario satu hari pada modul 7 harus sesuai dengan nilai berikut:

| Komponen | Hasil |
|---|---:|
| Jumlah kegiatan | 4 |
| Selesai | 2 |
| Pemasukan | Rp50.000 |
| Pengeluaran | Rp25.000 |
| Tabungan | Rp25.000 |
| Pengeluaran kategori Makan | Rp15.000 |
| Pengeluaran kategori Transport | Rp10.000 |

### D. Pembungkus API Flutter

Komponen yang harus dibuat:

- `Ringkasan.fromJson`
- Kelas `LaporanHarian`
- Kelas `LaporanApi`
- Method `harian(tanggal)`
- Method `rentang(mulai, sampai)`
- Unit test menggunakan `MockClient`

### E. Bukti Pengumpulan

Hasil pengerjaan tugas meliputi:

1. Source code implementasi endpoint laporan.
2. Screenshot Swagger kedua endpoint.
3. Tabel hasil pengujian bagian F.
4. Implementasi pembungkus laporan di Flutter.
5. Unit test menggunakan MockClient.

**Status tugas:** Belum dikerjakan.

## 9. Rubrik Penilaian

| Komponen | Bobot |
|---|---:|
| Bagian A–G berjalan dan migrasi Alembic benar | 30% |
| Tabel pengujian Swagger bagian F lengkap | 10% |
| Latihan mandiri | 15% |
| Endpoint laporan benar dan dihitung di SQL | 30% |
| LaporanApi dan unit test | 15% |
| **Total** | **100%** |

## 10. Pertanyaan Refleksi

Pertanyaan refleksi dari modul:

1. Mengapa POST membalas 201 dan DELETE membalas 204, bukan 200?
2. Apa yang dapat terjadi bila skema database diubah langsung lewat Adminer, bukan lewat revisi Alembic?
3. Mengapa PATCH memvalidasi ulang data gabungan? Berikan contoh data rusak yang dapat dicegah.
4. Mengapa pagination penting untuk aplikasi mobile? Apa fungsi header `X-Total-Count`?
5. Apa keuntungan `KegiatanApi` menerima `http.Client` melalui konstruktor?

## 11. Troubleshooting

| Permasalahan | Penanganan |
|---|---|
| Can't locate revision identified by | Periksa riwayat revisi database dan folder `alembic/versions`. Saat pengembangan, database dapat dibuat ulang jika memang aman menghapus datanya. |
| Table kegiatan already exists | Periksa apakah tabel dibuat manual di luar Alembic. |
| ModuleNotFoundError: No module named app | Jalankan Alembic dari direktori backend yang benar dan pastikan `prepend_sys_path = .` tersedia. |
| HTTP 422 padahal data terlihat benar | Periksa `detail[].loc` dan pesan validasi. Format tanggal harus `YYYY-MM-DD`. |
| Object of type date is not JSON serializable | Gunakan `RequestValidationError` untuk menangani kesalahan validasi dengan format respons yang sesuai. |
| Perubahan model tidak terdeteksi autogenerate | Pastikan model diimpor di `alembic/env.py`. |
| Flutter type Null is not a subtype of type int | Periksa nama field JSON dan kesesuaian tipe data respons. |

## 12. Referensi

Materi dan dokumentasi pendukung:

- [FastAPI — SQL Relational Databases](https://fastapi.tiangolo.com/tutorial/sql-databases/)
- [SQLAlchemy 2.0 ORM Quick Start](https://docs.sqlalchemy.org/en/20/orm/quickstart.html)
- [Alembic Tutorial](https://alembic.sqlalchemy.org/en/latest/tutorial.html)
- [Pydantic Validators](https://docs.pydantic.dev/latest/concepts/validators/)
- [MDN — HTTP Response Status Codes](https://developer.mozilla.org/en-US/docs/Web/HTTP/Status)

## 13. Kesimpulan

Praktikum Pemrograman Mobile Pertemuan 9 memberikan pemahaman mengenai pembangunan REST API menggunakan FastAPI, pemetaan database menggunakan SQLAlchemy, pengelolaan migrasi menggunakan Alembic, dan validasi data menggunakan Pydantic.

Melalui implementasi TabungKu Cloud, mahasiswa mempraktikkan pengelolaan data kegiatan dengan operasi CRUD, filter, pencarian, pagination, dan pengujian menggunakan Swagger UI.

Pengembangan selanjutnya diarahkan pada penyelesaian latihan mandiri, implementasi endpoint laporan harian dan rentang, serta pengembangan lapisan layanan laporan pada Flutter.

---

**Project:** TabungKu Cloud  
**Mata Kuliah:** Pemrograman Mobile  
**Pertemuan:** 9  
**Materi:** REST API CRUD dengan FastAPI, SQLAlchemy, dan Alembic
