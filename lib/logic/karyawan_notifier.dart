import 'package:flutter/foundation.dart';

import '../models/karyawan.dart';

class KaryawanNotifier extends ChangeNotifier {
  final List<Karyawan> _daftar = [];
  String _query = '';
  String? _divisi;

  List<Karyawan> get semua => List.unmodifiable(_daftar);

  List<Karyawan> get daftarTerfilter {
    final query = _query.toLowerCase();
    return List.unmodifiable(
      _daftar.where((k) {
        final cocokQuery =
            k.nama.toLowerCase().contains(query) ||
            k.divisi.toLowerCase().contains(query);
        return cocokQuery && (_divisi == null || k.divisi == _divisi);
      }),
    );
  }

  int get totalGaji => _daftar.fold(0, (total, k) => total + k.gajiPokok);

  void tambahKaryawan(Karyawan k) {
    if (_daftar.any((pegawai) => pegawai.nik == k.nik)) {
      throw StateError('NIK ${k.nik} sudah terdaftar.');
    }
    _daftar.add(k);
    notifyListeners();
  }

  void setSearch(String q) {
    if (_query == q) return;
    _query = q;
    notifyListeners();
  }

  void setDivisi(String? divisi) {
    if (_divisi == divisi) return;
    _divisi = divisi;
    notifyListeners();
  }

  void isiDataContoh({int jumlah = 60}) {
    _daftar
      ..clear()
      ..addAll(
        List.generate(jumlah, (i) {
          final divisi = const [
            'HR',
            'Finance',
            'Engineering',
            'Operations',
          ][i % 4];
          return Karyawan(
            nik: 'NIK${(i + 1).toString().padLeft(4, '0')}',
            nama: '${const ['Budi', 'Siti', 'Andi', 'Rina'][i % 4]} ${i + 1}',
            divisi: divisi,
            gajiPokok: 6000000 + (i % 10) * 250000,
            fotoUrl: 'https://i.pravatar.cc/150?img=${i % 70 + 1}',
          );
        }),
      );
    notifyListeners();
  }
}
