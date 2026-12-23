import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../models/mahasiswa.dart';
import '../models/mata_kuliah.dart';

/// Singleton pembungkus SQLite untuk tabel mahasiswa dan mata_kuliah.
class DatabaseHelper {
  DatabaseHelper._();

  static final DatabaseHelper instance = DatabaseHelper._();

  static const _namaBerkas = 'akademik.db';
  static const _versi = 1;

  static const tabelMahasiswa = 'mahasiswa';
  static const tabelMataKuliah = 'mata_kuliah';

  Database? _database;

  Future<Database> get database async => _database ??= await _buka();

  Future<Database> _buka() async {
    final folder = await getDatabasesPath();
    return openDatabase(
      p.join(folder, _namaBerkas),
      version: _versi,
      onCreate: _buatTabel,
    );
  }

  Future<void> _buatTabel(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tabelMahasiswa (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        nim TEXT NOT NULL,
        semester INTEGER NOT NULL,
        programStudi TEXT NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE $tabelMataKuliah (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        kode TEXT NOT NULL,
        namaMk TEXT NOT NULL,
        sks INTEGER NOT NULL,
        semester INTEGER NOT NULL
      )
    ''');
    await _isiDataAwal(db);
  }

  Future<void> _isiDataAwal(Database db) async {
    const awalMahasiswa = [
      ['Rina Amelia', '2023001', 5, 'Sistem Informasi'],
      ['Budi Santoso', '2023002', 5, 'Sistem Informasi'],
      ['Siti Rahma', '2024003', 3, 'Sistem Informasi'],
    ];
    for (final m in awalMahasiswa) {
      await db.insert(tabelMahasiswa, {
        'nama': m[0],
        'nim': m[1],
        'semester': m[2],
        'programStudi': m[3],
      });
    }

    const awalMataKuliah = [
      ['SIF65005', 'Pemrograman Mobile', 4, 5],
      ['SIF65002', 'Rekayasa Perangkat Lunak', 3, 5],
    ];
    for (final mk in awalMataKuliah) {
      await db.insert(tabelMataKuliah, {
        'kode': mk[0],
        'namaMk': mk[1],
        'sks': mk[2],
        'semester': mk[3],
      });
    }
  }

  Future<List<Mahasiswa>> semuaMahasiswa() async {
    final db = await database;
    final rows = await db.query(tabelMahasiswa, orderBy: 'id ASC');
    return rows.map(Mahasiswa.fromMap).toList();
  }

  Future<Mahasiswa> tambahMahasiswa(Mahasiswa data) async {
    final db = await database;
    final values = data.toMap()..remove('id');
    final id = await db.insert(tabelMahasiswa, values);
    return data.copyWith(id: '$id');
  }

  Future<void> ubahMahasiswa(Mahasiswa data) async {
    final db = await database;
    final jumlah = await db.update(
      tabelMahasiswa,
      data.toMap()..remove('id'),
      where: 'id = ?',
      whereArgs: [data.id],
    );
    if (jumlah == 0) throw StateError('Data mahasiswa tidak ditemukan.');
  }

  Future<void> hapusMahasiswa(String id) async {
    final db = await database;
    final jumlah = await db.delete(
      tabelMahasiswa,
      where: 'id = ?',
      whereArgs: [id],
    );
    if (jumlah == 0) throw StateError('Data mahasiswa tidak ditemukan.');
  }

  Future<List<MataKuliah>> semuaMataKuliah() async {
    final db = await database;
    final rows = await db.query(tabelMataKuliah, orderBy: 'id ASC');
    return rows.map(MataKuliah.fromMap).toList();
  }

  Future<MataKuliah> tambahMataKuliah(MataKuliah data) async {
    final db = await database;
    final values = data.toMap()..remove('id');
    final id = await db.insert(tabelMataKuliah, values);
    return data.copyWith(id: '$id');
  }

  Future<void> ubahMataKuliah(MataKuliah data) async {
    final db = await database;
    final jumlah = await db.update(
      tabelMataKuliah,
      data.toMap()..remove('id'),
      where: 'id = ?',
      whereArgs: [data.id],
    );
    if (jumlah == 0) throw StateError('Data mata kuliah tidak ditemukan.');
  }

  Future<void> hapusMataKuliah(String id) async {
    final db = await database;
    final jumlah = await db.delete(
      tabelMataKuliah,
      where: 'id = ?',
      whereArgs: [id],
    );
    if (jumlah == 0) throw StateError('Data mata kuliah tidak ditemukan.');
  }

  Future<void> tutup() async {
    final db = _database;
    _database = null;
    await db?.close();
  }
}
