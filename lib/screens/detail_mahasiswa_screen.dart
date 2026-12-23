import 'package:material_ui/material_ui.dart';

import '../models/mahasiswa.dart';

class DetailMahasiswaScreen extends StatelessWidget {
  final Mahasiswa mahasiswa;

  const DetailMahasiswaScreen({super.key, required this.mahasiswa});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Mahasiswa')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          CircleAvatar(
            radius: 38,
            backgroundColor: const Color(0xFF00796B),
            foregroundColor: Colors.white,
            child: Text(
              mahasiswa.nama.isEmpty ? '?' : mahasiswa.nama[0].toUpperCase(),
              style: const TextStyle(fontSize: 28),
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              mahasiswa.nama,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          const SizedBox(height: 20),
          _baris('NIM', mahasiswa.nim),
          _baris('Semester', '${mahasiswa.semester}'),
          _baris('Program Studi', mahasiswa.programStudi),
        ],
      ),
    );
  }

  Widget _baris(String label, String value) {
    return Card(
      child: ListTile(title: Text(label), subtitle: Text(value)),
    );
  }
}
