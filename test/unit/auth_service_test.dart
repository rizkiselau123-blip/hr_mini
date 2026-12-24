import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:hr_mini/services/auth_repository.dart';
import 'package:hr_mini/services/auth_service.dart';

import 'auth_service_test.mocks.dart';

@GenerateNiceMocks([MockSpec<AuthRepository>()])
void main() {
  late MockAuthRepository repo;
  late AuthService service;
  setUp(() {
    repo = MockAuthRepository();
    service = AuthService(repo: repo);
  });
  test('masuk mengembalikan uid', () async {
    when(repo.signIn(email: anyNamed('email'), password: anyNamed('password')))
        .thenAnswer((_) async => 'uid');
    service.email = 'admin@company.com';
    service.password = 'Admin123!';
    expect(await service.masuk(), 'uid');
  });
  test('email dipangkas dan dikecilkan', () async {
    when(repo.signIn(email: 'admin@company.com', password: 'pw'))
        .thenAnswer((_) async => 'uid');
    service.email = ' Admin@Company.com ';
    service.password = 'pw';
    await service.masuk();
    verify(repo.signIn(email: 'admin@company.com', password: 'pw')).called(1);
  });
  test('user tidak ditemukan diterjemahkan', () async {
    when(repo.signIn(email: anyNamed('email'), password: anyNamed('password')))
        .thenThrow(const AuthFailure('user-not-found'));
    expect(
      () => service.masuk(),
      throwsA(
        isA<AuthException>().having(
          (e) => e.pesan,
          'pesan',
          'Email tidak terdaftar.',
        ),
      ),
    );
  });
  test('password salah diterjemahkan', () async {
    when(repo.signIn(email: anyNamed('email'), password: anyNamed('password')))
        .thenThrow(const AuthFailure('wrong-password'));
    expect(
      () => service.masuk(),
      throwsA(
        isA<AuthException>().having((e) => e.pesan, 'pesan', 'Password salah.'),
      ),
    );
  });
  test('keluar memanggil signOut saja', () async {
    when(repo.signOut()).thenAnswer((_) async {});
    await service.keluar();
    verify(repo.signOut()).called(1);
    verifyNoMoreInteractions(repo);
  });
}
