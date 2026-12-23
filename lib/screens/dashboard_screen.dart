import 'package:material_ui/material_ui.dart';

import '../models/mahasiswa.dart';
import '../models/mata_kuliah.dart';
import '../services/akademik_service.dart';
import 'detail_mahasiswa_screen.dart';
import 'form_mahasiswa.dart';
import 'form_mata_kuliah_screen.dart';

class DashboardScreen extends StatefulWidget {
  final AkademikService service;

  const DashboardScreen({super.key, required this.service});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _tab = 0;

  Future<void> _formMahasiswa([Mahasiswa? data]) async {
    final hasil = await Navigator.push<Mahasiswa>(
      context,
      MaterialPageRoute(builder: (_) => FormMahasiswa(mahasiswa: data)),
    );
    if (!mounted || hasil == null) return;

    if (data == null) {
      await widget.service.tambahMahasiswa(hasil);
    } else {
      await widget.service.ubahMahasiswa(hasil);
    }
    if (!mounted) return;
    setState(() {});
  }

  Future<void> _formMataKuliah([MataKuliah? data]) async {
    final hasil = await Navigator.push<MataKuliah>(
      context,
      MaterialPageRoute(builder: (_) => FormMataKuliahScreen(mataKuliah: data)),
    );
    if (!mounted || hasil == null) return;

    if (data == null) {
      await widget.service.tambahMataKuliah(hasil);
    } else {
      await widget.service.ubahMataKuliah(hasil);
    }
    if (!mounted) return;
    setState(() {});
  }

  Future<bool> _konfirmasiHapus(String nama) async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Hapus data?'),
            content: Text('Anda yakin ingin menghapus "$nama"?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Batal'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Hapus'),
              ),
            ],
          ),
        ) ??
        false;
  }

  Future<void> _hapusMahasiswa(Mahasiswa data) async {
    if (!await _konfirmasiHapus(data.nama) || !mounted) return;
    await widget.service.hapusMahasiswa(data.id);
    if (!mounted) return;
    setState(() {});
  }

  Future<void> _hapusMataKuliah(MataKuliah data) async {
    if (!await _konfirmasiHapus(data.namaMk) || !mounted) return;
    await widget.service.hapusMataKuliah(data.id);
    if (!mounted) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final mahasiswaAktif = _tab == 0;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          mahasiswaAktif
              ? 'Data Mahasiswa (${widget.service.mahasiswa.length})'
              : 'Mata Kuliah (${widget.service.mataKuliah.length})',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        backgroundColor: const Color(0xFFB2DFDB),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFF00695C),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'READ',
              style: TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: mahasiswaAktif ? _daftarMahasiswa() : _daftarMataKuliah(),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
            child: Align(
              alignment: Alignment.centerRight,
              child: FilledButton.icon(
                onPressed: mahasiswaAktif
                    ? () => _formMahasiswa()
                    : () => _formMataKuliah(),
                icon: const Icon(Icons.add, size: 18),
                label: Text(mahasiswaAktif ? 'Tambah Mahasiswa' : 'Tambah MK'),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF00796B),
                  elevation: 3,
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (index) => setState(() => _tab = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.groups), label: 'Mahasiswa'),
          NavigationDestination(
            icon: Icon(Icons.menu_book),
            label: 'Mata Kuliah',
          ),
        ],
      ),
    );
  }

  Widget _daftarMahasiswa() {
    final data = widget.service.mahasiswa;
    if (data.isEmpty) {
      return const Center(child: Text('Belum ada data mahasiswa.'));
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      itemCount: data.length,
      itemBuilder: (context, index) {
        final item = data[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DetailMahasiswaScreen(mahasiswa: item),
              ),
            ),
            leading: CircleAvatar(
              backgroundColor: const Color(0xFF00796B),
              foregroundColor: Colors.white,
              child: Text(item.nama.isEmpty ? '?' : item.nama[0].toUpperCase()),
            ),
            title: Text(
              item.nama,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              'NIM: ${item.nim} · Sem. ${item.semester}\n${item.programStudi}',
            ),
            isThreeLine: true,
            trailing: Wrap(
              spacing: 0,
              children: [
                IconButton(
                  tooltip: 'Edit',
                  onPressed: () => _formMahasiswa(item),
                  icon: const Icon(Icons.edit, color: Color(0xFF795548)),
                ),
                IconButton(
                  tooltip: 'Hapus',
                  onPressed: () => _hapusMahasiswa(item),
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _daftarMataKuliah() {
    final data = widget.service.mataKuliah;
    if (data.isEmpty) {
      return const Center(child: Text('Belum ada data mata kuliah.'));
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      itemCount: data.length,
      itemBuilder: (context, index) {
        final item = data[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: const Color(0xFF00796B),
              foregroundColor: Colors.white,
              child: Text('${item.sks}'),
            ),
            title: Text(
              item.namaMk,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              'Kode: ${item.kode} · ${item.sks} SKS · Sem. ${item.semester}',
            ),
            trailing: Wrap(
              spacing: 0,
              children: [
                IconButton(
                  tooltip: 'Edit',
                  onPressed: () => _formMataKuliah(item),
                  icon: const Icon(Icons.edit, color: Color(0xFF795548)),
                ),
                IconButton(
                  tooltip: 'Hapus',
                  onPressed: () => _hapusMataKuliah(item),
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
