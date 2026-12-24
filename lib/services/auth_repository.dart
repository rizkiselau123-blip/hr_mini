abstract class AuthRepository {
  Future<String> signIn({required String email, required String password});
  Future<String> signUp({required String email, required String password});
  Future<void> signOut();
}

class AuthFailure implements Exception {
  const AuthFailure(this.code);
  final String code;
}

class FakeAuthRepository implements AuthRepository {
  final Map<String, String> _akun = {'admin@company.com': 'Admin123!'};

  @override
  Future<String> signIn({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 800));
    final sandi = _akun[email];
    if (sandi == null) throw const AuthFailure('user-not-found');
    if (sandi != password) throw const AuthFailure('wrong-password');
    return email == 'admin@company.com' ? 'uid-admin' : 'uid-${email.hashCode}';
  }

  @override
  Future<String> signUp({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (_akun.containsKey(email)) {
      throw const AuthFailure('email-already-in-use');
    }
    if (password.length < 6) {
      throw const AuthFailure('weak-password');
    }
    _akun[email] = password;
    return 'uid-${email.hashCode}';
  }

  @override
  Future<void> signOut() async {
    await Future<void>.delayed(const Duration(milliseconds: 800));
  }
}
