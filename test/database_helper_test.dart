import 'dart:io';

import 'package:crud/models/mahasiswa.dart';
import 'package:crud/models/mata_kuliah.dart';
import 'package:crud/services/database_helper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  late Directory folder;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  setUp(() async {
    folder = await Directory.systemTemp.createTemp('crud_db_test');
    await databaseFactory.setDatabasesPath(folder.path);
  });

  tearDown(() async {
    await DatabaseHelper.instance.tutup();
    await folder.delete(recursive: true);
  });

  test('database baru berisi data awal', () async {
    final db = DatabaseHelper.instance;

    final mahasiswa = await db.semuaMahasiswa();
    final mataKuliah = await db.semuaMataKuliah();

    expect(mahasiswa.map((m) => m.nama), [
      'Rina Amelia',
      'Budi Santoso',
      'Siti Rahma',
    ]);
    expect(mataKuliah.map((mk) => mk.kode), ['SIF65005', 'SIF65002']);
  });

  test('tambah, ubah, dan hapus mahasiswa tersimpan di tabel', () async {
    final db = DatabaseHelper.instance;

    final baru = await db.tambahMahasiswa(
      const Mahasiswa(
        id: '',
        nama: 'Albatin Novriyadi',
        nim: '701240082',
        semester: 5,
        programStudi: 'Sistem Informasi',
      ),
    );
    expect(baru.id, '4');

    await db.ubahMahasiswa(
      baru.copyWith(nama: 'Albatin N.', semester: 6),
    );
    final setelahUbah = await db.semuaMahasiswa();
    expect(setelahUbah.last.nama, 'Albatin N.');
    expect(setelahUbah.last.semester, 6);

    await db.hapusMahasiswa('1');
    final setelahHapus = await db.semuaMahasiswa();
    expect(setelahHapus.map((m) => m.id), ['2', '3', '4']);
    expect(setelahHapus.map((m) => m.nama), isNot(contains('Rina Amelia')));
  });

  test('tambah, ubah, dan hapus mata kuliah tersimpan di tabel', () async {
    final db = DatabaseHelper.instance;

    final baru = await db.tambahMataKuliah(
      const MataKuliah(
        id: '',
        kode: 'SIF65010',
        namaMk: 'Basis Data Lanjut',
        sks: 3,
        semester: 5,
      ),
    );
    expect(baru.id, '3');

    await db.ubahMataKuliah(baru.copyWith(sks: 4, semester: 6));
    final setelahUbah = await db.semuaMataKuliah();
    expect(setelahUbah.last.sks, 4);
    expect(setelahUbah.last.semester, 6);

    await db.hapusMataKuliah('2');
    final setelahHapus = await db.semuaMataKuliah();
    expect(setelahHapus.map((mk) => mk.kode), ['SIF65005', 'SIF65010']);
  });

  test('data terakhir tetap ada setelah database ditutup dan dibuka lagi',
      () async {
    final db = DatabaseHelper.instance;

    final ditambah = await db.tambahMahasiswa(
      const Mahasiswa(
        id: '',
        nama: 'Albatin Novriyadi',
        nim: '701240082',
        semester: 5,
        programStudi: 'Sistem Informasi',
      ),
    );
    await db.ubahMahasiswa(ditambah.copyWith(semester: 6));
    await db.hapusMahasiswa('2');

    await db.tutup();

    final mahasiswaSetelahBuka = await db.semuaMahasiswa();
    expect(mahasiswaSetelahBuka.map((m) => m.nim), [
      '2023001',
      '2024003',
      '701240082',
    ]);
    final terakhir = mahasiswaSetelahBuka.last;
    expect(terakhir.nama, 'Albatin Novriyadi');
    expect(terakhir.semester, 6);
  });
}
