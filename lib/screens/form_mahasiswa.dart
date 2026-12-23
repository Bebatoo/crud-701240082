import 'package:material_ui/material_ui.dart';

import '../models/mahasiswa.dart';

class FormMahasiswa extends StatefulWidget {
  final Mahasiswa? mahasiswa;

  const FormMahasiswa({super.key, this.mahasiswa});

  @override
  State<FormMahasiswa> createState() => _FormMahasiswaState();
}

class _FormMahasiswaState extends State<FormMahasiswa> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nama;
  late final TextEditingController _nim;
  late final TextEditingController _semester;
  late final TextEditingController _prodi;

  @override
  void initState() {
    super.initState();
    final data = widget.mahasiswa;
    _nama = TextEditingController(text: data?.nama ?? '');
    _nim = TextEditingController(text: data?.nim ?? '');
    _semester = TextEditingController(text: data?.semester.toString() ?? '');
    _prodi = TextEditingController(text: data?.programStudi ?? '');
  }

  @override
  void dispose() {
    _nama.dispose();
    _nim.dispose();
    _semester.dispose();
    _prodi.dispose();
    super.dispose();
  }

  String? _wajib(String? value) =>
      value == null || value.trim().isEmpty ? 'Bagian ini wajib diisi.' : null;

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      Mahasiswa(
        id: widget.mahasiswa?.id ?? '',
        nama: _nama.text.trim(),
        nim: _nim.text.trim(),
        semester: int.parse(_semester.text.trim()),
        programStudi: _prodi.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final edit = widget.mahasiswa != null;
    return Scaffold(
      appBar: AppBar(title: Text(edit ? 'Edit Mahasiswa' : 'Tambah Mahasiswa')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nama,
              decoration: const InputDecoration(
                labelText: 'Nama lengkap',
                border: OutlineInputBorder(),
              ),
              validator: _wajib,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _nim,
              decoration: const InputDecoration(
                labelText: 'NIM',
                border: OutlineInputBorder(),
              ),
              validator: _wajib,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _semester,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Semester',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (_wajib(value) != null) return _wajib(value);
                if (int.tryParse(value!.trim()) == null) {
                  return 'Semester harus berupa angka.';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _prodi,
              decoration: const InputDecoration(
                labelText: 'Program studi',
                border: OutlineInputBorder(),
              ),
              validator: _wajib,
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _simpan,
              child: Text(edit ? 'Simpan Perubahan' : 'Tambah Mahasiswa'),
            ),
          ],
        ),
      ),
    );
  }
}
