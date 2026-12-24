import 'auth_repository.dart';

class AuthException implements Exception {
  const AuthException(this.pesan);
  final String pesan;
}

class AuthService {
  AuthService({required AuthRepository repo}) {
    _repo = repo;
  }

  late final AuthRepository _repo;
  String email = '';
  String password = '';

  Future<String> masuk() async {
    try {
      return await _repo.signIn(
        email: email.trim().toLowerCase(),
        password: password,
      );
    } on AuthFailure catch (e) {
      throw AuthException(pesanError(e.code));
    }
  }

  Future<String> daftar({
    required String email,
    required String password,
  }) async {
    try {
      return await _repo.signUp(
        email: email.trim().toLowerCase(),
        password: password,
      );
    } on AuthFailure catch (e) {
      throw AuthException(pesanError(e.code));
    }
  }

  Future<void> keluar() => _repo.signOut();

  static String pesanError(String code) => switch (code) {
    'user-not-found' => 'Email tidak terdaftar.',
    'wrong-password' || 'invalid-credential' => 'Password salah.',
    'too-many-requests' => 'Terlalu banyak percobaan. Coba lagi nanti.',
    'email-already-in-use' => 'Email ini sudah terdaftar.',
    'weak-password' => 'Kata sandi minimal 6 karakter.',
    _ => 'Terjadi kesalahan ($code).',
  };
}
