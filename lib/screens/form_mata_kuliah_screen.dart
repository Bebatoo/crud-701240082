import 'package:material_ui/material_ui.dart';

import '../models/mata_kuliah.dart';

class FormMataKuliahScreen extends StatefulWidget {
  final MataKuliah? mataKuliah;

  const FormMataKuliahScreen({super.key, this.mataKuliah});

  @override
  State<FormMataKuliahScreen> createState() => _FormMataKuliahScreenState();
}

class _FormMataKuliahScreenState extends State<FormMataKuliahScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _kode;
  late final TextEditingController _nama;
  late final TextEditingController _sks;
  late final TextEditingController _semester;

  @override
  void initState() {
    super.initState();
    final data = widget.mataKuliah;
    _kode = TextEditingController(text: data?.kode ?? '');
    _nama = TextEditingController(text: data?.namaMk ?? '');
    _sks = TextEditingController(text: data?.sks.toString() ?? '');
    _semester = TextEditingController(text: data?.semester.toString() ?? '');
  }

  @override
  void dispose() {
    _kode.dispose();
    _nama.dispose();
    _sks.dispose();
    _semester.dispose();
    super.dispose();
  }

  String? _wajib(String? value) =>
      value == null || value.trim().isEmpty ? 'Bagian ini wajib diisi.' : null;

  String? _angkaPositif(String? value) {
    if (_wajib(value) != null) return _wajib(value);
    final angka = int.tryParse(value!.trim());
    if (angka == null || angka < 1) return 'Masukkan angka minimal 1.';
    return null;
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      MataKuliah(
        id: widget.mataKuliah?.id ?? '',
        kode: _kode.text.trim(),
        namaMk: _nama.text.trim(),
        sks: int.parse(_sks.text.trim()),
        semester: int.parse(_semester.text.trim()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final edit = widget.mataKuliah != null;
    return Scaffold(
      appBar: AppBar(title: Text(edit ? 'Edit Mata Kuliah' : 'Tambah Mata Kuliah')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nama,
              decoration: const InputDecoration(
                labelText: 'Nama mata kuliah',
                border: OutlineInputBorder(),
              ),
              validator: _wajib,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _kode,
              decoration: const InputDecoration(
                labelText: 'Kode mata kuliah',
                border: OutlineInputBorder(),
              ),
              validator: _wajib,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _sks,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Jumlah SKS',
                border: OutlineInputBorder(),
              ),
              validator: _angkaPositif,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _semester,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Semester',
                border: OutlineInputBorder(),
              ),
              validator: _angkaPositif,
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _simpan,
              child: Text(edit ? 'Simpan Perubahan' : 'Tambah Mata Kuliah'),
            ),
          ],
        ),
      ),
    );
  }
}