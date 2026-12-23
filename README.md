# Aplikasi CRUD Data Mahasiswa dan Mata Kuliah

Aplikasi Android CRUD (Create, Read, Update, Delete) untuk data mahasiswa dan
mata kuliah. Data disimpan di SQLite lokal lewat `sqflite` sehingga tetap ada
setelah aplikasi ditutup, dan seluruh akses database melewati satu kelas
`DatabaseHelper` bergaya singleton.

| | |
|---|---|
| Nama | Albatin Novriyadi |
| NIM | 701240082 |
| Program studi | Sistem Informasi |
| Framework | Flutter 3.50 (Dart 3.14) |

## Fitur

- **Data mahasiswa**: daftar, detail, tambah, ubah, dan hapus dengan dialog
  konfirmasi.
- **Data mata kuliah**: daftar, tambah, ubah, dan hapus dengan dialog
  konfirmasi.
- **Penyimpanan SQLite**: dua tabel (`mahasiswa` dan `mata_kuliah`) dibuat dan
  diisi data awal lewat `DatabaseHelper.instance`.
- **Persistensi**: data terakhir tetap tampil setelah aplikasi dihentikan paksa
  lalu dibuka kembali.
- **Antarmuka bahasa Indonesia** dengan Material 3.

## Skema database

Berkas: `akademik.db` (dibuat oleh `lib/services/database_helper.dart`).

```
mahasiswa
  id            INTEGER PRIMARY KEY AUTOINCREMENT
  nama          TEXT NOT NULL
  nim           TEXT NOT NULL
  semester      INTEGER NOT NULL
  programStudi  TEXT NOT NULL

mata_kuliah
  id            INTEGER PRIMARY KEY AUTOINCREMENT
  kode          TEXT NOT NULL
  namaMk        TEXT NOT NULL
  sks           INTEGER NOT NULL
  semester      INTEGER NOT NULL
```

## Struktur proyek

```
lib/
├── main.dart                         Titik masuk, memuat data dari database
├── models/
│   ├── mahasiswa.dart                Model + fromMap/toMap
│   └── mata_kuliah.dart              Model + fromMap/toMap
├── screens/
│   ├── dashboard_screen.dart         Daftar, tambah, ubah, hapus (dengan konfirmasi)
│   ├── detail_mahasiswa_screen.dart  Detail satu mahasiswa
│   ├── form_mahasiswa.dart           Form tambah/ubah mahasiswa
│   └── form_mata_kuliah_screen.dart  Form tambah/ubah mata kuliah
├── services/
│   ├── database_helper.dart          Singleton pembungkus SQLite + CRUD
│   └── akademik_service.dart         Layanan data untuk layar
└── widgets/
    ├── baris_info.dart
    └── kartu_mahasiswa.dart
test/
└── database_helper_test.dart         Uji tabel dan persistensi database
```

## Dependensi

| Paket | Versi | Keterangan |
|---|---|---|
| `sqflite` | ^2.4.8 | Penyimpanan SQLite |
| `path` | ^1.9.1 | Menyusun lokasi berkas database |
| `material_ui` | ^1.14.0 | Pustaka Material untuk Flutter 3.50 |
| `sqflite_common_ffi` | dev | Menjalankan SQLite saat `flutter test` |

## Menjalankan

```bash
flutter pub get
flutter test
flutter run
```

`flutter analyze` selesai tanpa masalah (0 issues).
