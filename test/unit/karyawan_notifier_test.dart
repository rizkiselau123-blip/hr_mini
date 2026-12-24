import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mini/logic/karyawan_notifier.dart';
import 'package:hr_mini/models/karyawan.dart';

void main() {
  Karyawan item(String nik, String nama, String divisi) =>
      Karyawan(nik: nik, nama: nama, divisi: divisi, gajiPokok: 100);
  test('setSearch memfilter nama tanpa membedakan kapital', () {
    final notifier = KaryawanNotifier()
      ..tambahKaryawan(item('1', 'Budi Santoso', 'HR'))
      ..tambahKaryawan(item('2', 'Siti', 'Finance'));
    notifier.setSearch('bUdI');
    expect(notifier.daftarTerfilter.map((k) => k.nik), ['1']);
  });
  test('setDivisi dan setSearch dapat dikombinasikan', () {
    final notifier = KaryawanNotifier()
      ..tambahKaryawan(item('1', 'Budi 10', 'HR'))
      ..tambahKaryawan(item('2', 'Budi 11', 'Finance'));
    notifier.setDivisi('HR');
    notifier.setSearch('budi');
    expect(notifier.daftarTerfilter.map((k) => k.nik), ['1']);
  });
  test('menolak NIK duplikat', () {
    final notifier = KaryawanNotifier()
      ..tambahKaryawan(item('1', 'Budi', 'HR'));
    expect(
      () => notifier.tambahKaryawan(item('1', 'Siti', 'Finance')),
      throwsStateError,
    );
  });
  test('notifyListeners dipanggil sekali', () {
    final notifier = KaryawanNotifier();
    var calls = 0;
    notifier.addListener(() => calls++);
    notifier.tambahKaryawan(item('1', 'Budi', 'HR'));
    expect(calls, 1);
  });
}
