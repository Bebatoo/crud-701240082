import '../models/mahasiswa.dart';
import '../models/mata_kuliah.dart';

class AkademikService {
  int _idMahasiswa = 4;
  int _idMataKuliah = 3;

  final List<Mahasiswa> _mahasiswa = [
    const Mahasiswa(
      id: 'm1',
      nama: 'Rina Amelia',
      nim: '2023001',
      semester: 5,
      programStudi: 'Sistem Informasi',
    ),
    const Mahasiswa(
      id: 'm2',
      nama: 'Budi Santoso',
      nim: '2023002',
      semester: 5,
      programStudi: 'Sistem Informasi',
    ),
    const Mahasiswa(
      id: 'm3',
      nama: 'Siti Rahma',
      nim: '2024003',
      semester: 3,
      programStudi: 'Sistem Informasi',
    ),
  ];

  final List<MataKuliah> _mataKuliah = [
    const MataKuliah(
      id: 'mk1',
      kode: 'SIF65005',
      namaMk: 'Pemrograman Mobile',
      sks: 4,
      semester: 5,
    ),
    const MataKuliah(
      id: 'mk2',
      kode: 'SIF65002',
      namaMk: 'Rekayasa Perangkat Lunak',
      sks: 3,
      semester: 5,
    ),
  ];

  List<Mahasiswa> get mahasiswa => List.unmodifiable(_mahasiswa);
  List<MataKuliah> get mataKuliah => List.unmodifiable(_mataKuliah);

  void tambahMahasiswa(Mahasiswa data) {
    _mahasiswa.add(data.copyWith(id: 'm${_idMahasiswa++}'));
  }

  void ubahMahasiswa(Mahasiswa data) {
    final index = _mahasiswa.indexWhere((item) => item.id == data.id);
    if (index == -1) throw StateError('Data mahasiswa tidak ditemukan.');
    _mahasiswa[index] = data;
  }

  void hapusMahasiswa(String id) {
    final index = _mahasiswa.indexWhere((item) => item.id == id);
    if (index == -1) throw StateError('Data mahasiswa tidak ditemukan.');
    _mahasiswa.removeAt(index);
  }

  void tambahMataKuliah(MataKuliah data) {
    _mataKuliah.add(data.copyWith(id: 'mk${_idMataKuliah++}'));
  }

  void ubahMataKuliah(MataKuliah data) {
    final index = _mataKuliah.indexWhere((item) => item.id == data.id);
    if (index == -1) throw StateError('Data mata kuliah tidak ditemukan.');
    _mataKuliah[index] = data;
  }

  void hapusMataKuliah(String id) {
    final index = _mataKuliah.indexWhere((item) => item.id == id);
    if (index == -1) throw StateError('Data mata kuliah tidak ditemukan.');
    _mataKuliah.removeAt(index);
  }
}