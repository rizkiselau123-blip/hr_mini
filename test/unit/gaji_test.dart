import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mini/logic/gaji.dart';

void main() {
  group('hitungGajiBersih', () {
    test(
      'menghitung tanpa potongan',
      () => expect(hitungGajiBersih(gajiPokok: 100, potonganPersen: 0), 100),
    );
    test(
      'menghitung tunjangan dan potongan',
      () => expect(
        hitungGajiBersih(
          gajiPokok: 10000000,
          tunjangan: 1200000,
          potonganPersen: 5,
        ),
        10640000,
      ),
    );
    test(
      'membulatkan hasil',
      () => expect(hitungGajiBersih(gajiPokok: 101, potonganPersen: 10), 91),
    );
    test(
      'menolak gaji negatif',
      () => expect(
        () => hitungGajiBersih(gajiPokok: -1, potonganPersen: 0),
        throwsArgumentError,
      ),
    );
    test(
      'menolak potongan di atas 100',
      () => expect(
        () => hitungGajiBersih(gajiPokok: 1, potonganPersen: 101),
        throwsArgumentError,
      ),
    );
  });
  group('validasiEmail', () {
    test(
      'menolak kosong',
      () => expect(validasiEmail(''), 'Email tidak boleh kosong'),
    );
    test(
      'menolak format salah',
      () => expect(validasiEmail('bukan-email'), 'Format email tidak valid'),
    );
    test(
      'menerima email valid',
      () => expect(validasiEmail('user.name+hr@example.co.id'), isNull),
    );
  });
  test('progress menangani total nol', () => expect(hitungProgress(1, 0), 0));
  test(
    'rupiah mendukung nilai negatif',
    () => expect(formatRupiah(-10120000), '-Rp 10.120.000'),
  );
}
