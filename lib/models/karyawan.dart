class Karyawan {
  const Karyawan({
    required this.nik,
    required this.nama,
    required this.divisi,
    required this.gajiPokok,
    this.fotoUrl = '',
  });

  final String nik;
  final String nama;
  final String divisi;
  final int gajiPokok;
  final String fotoUrl;
}
