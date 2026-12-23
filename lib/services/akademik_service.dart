import '../models/mahasiswa.dart';
import '../models/mata_kuliah.dart';
import 'database_helper.dart';

/// Layanan akademik yang menyimpan data lewat [DatabaseHelper].
///
/// Daftar disimpan di memori sebagai cache supaya layar bisa membacanya
/// secara sinkron, sedangkan setiap perubahan langsung ditulis ke SQLite.
class AkademikService {
  final DatabaseHelper _dbHelper;
  List<Mahasiswa> _mahasiswa = [];
  List<MataKuliah> _mataKuliah = [];

  AkademikService({DatabaseHelper? dbHelper})
      : _dbHelper = dbHelper ?? DatabaseHelper.instance;

  List<Mahasiswa> get mahasiswa => List.unmodifiable(_mahasiswa);
  List<MataKuliah> get mataKuliah => List.unmodifiable(_mataKuliah);

  /// Membaca ulang seluruh data dari database.
  Future<void> muat() async {
    _mahasiswa = await _dbHelper.semuaMahasiswa();
    _mataKuliah = await _dbHelper.semuaMataKuliah();
  }

  Future<void> tambahMahasiswa(Mahasiswa data) async {
    await _dbHelper.tambahMahasiswa(data);
    await muat();
  }

  Future<void> ubahMahasiswa(Mahasiswa data) async {
    await _dbHelper.ubahMahasiswa(data);
    await muat();
  }

  Future<void> hapusMahasiswa(String id) async {
    await _dbHelper.hapusMahasiswa(id);
    await muat();
  }

  Future<void> tambahMataKuliah(MataKuliah data) async {
    await _dbHelper.tambahMataKuliah(data);
    await muat();
  }

  Future<void> ubahMataKuliah(MataKuliah data) async {
    await _dbHelper.ubahMataKuliah(data);
    await muat();
  }

  Future<void> hapusMataKuliah(String id) async {
    await _dbHelper.hapusMataKuliah(id);
    await muat();
  }
}
