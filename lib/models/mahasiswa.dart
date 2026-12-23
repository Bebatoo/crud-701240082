class Mahasiswa {
  final String id;
  final String nama;
  final String nim;
  final int semester;
  final String programStudi;

  const Mahasiswa({
    required this.id,
    required this.nama,
    required this.nim,
    required this.semester,
    required this.programStudi,
  });

  Mahasiswa copyWith({
    String? id,
    String? nama,
    String? nim,
    int? semester,
    String? programStudi,
  }) {
    return Mahasiswa(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      nim: nim ?? this.nim,
      semester: semester ?? this.semester,
      programStudi: programStudi ?? this.programStudi,
    );
  }

  factory Mahasiswa.fromMap(Map<String, dynamic> map) {
    return Mahasiswa(
      id: map['id']?.toString() ?? '',
      nama: map['nama']?.toString() ?? '',
      nim: map['nim']?.toString() ?? '',
      semester: int.tryParse(map['semester']?.toString() ?? '') ?? 1,
      programStudi: map['programStudi']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'nama': nama,
    'nim': nim,
    'semester': semester,
    'programStudi': programStudi,
  };
}
