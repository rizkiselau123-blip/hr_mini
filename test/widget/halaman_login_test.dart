import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';
import 'package:hr_mini/logic/karyawan_notifier.dart';
import 'package:hr_mini/pages/halaman_karyawan.dart';
import 'package:hr_mini/pages/halaman_login.dart';
import 'package:hr_mini/services/auth_service.dart';

import 'halaman_login_test.mocks.dart';

@GenerateNiceMocks([MockSpec<AuthService>()])
void main() {
  late MockAuthService service;
  Future<void> render(WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<AuthService>.value(value: service),
          ChangeNotifierProvider(
            create: (_) => KaryawanNotifier()..isiDataContoh(),
          ),
        ],
        child: MaterialApp(
          routes: {
            '/': (_) => const HalamanLogin(),
            '/karyawan': (_) => const HalamanKaryawan(),
          },
          initialRoute: '/',
        ),
      ),
    );
  }

  setUp(() => service = MockAuthService());
  testWidgets('menampilkan form login', (tester) async {
    await render(tester);
    expect(find.text('HR System'), findsOneWidget);
    expect(find.text('Email Karyawan'), findsOneWidget);
    expect(find.text('Kata Sandi'), findsOneWidget);
    expect(find.text('Masuk'), findsOneWidget);
  });
  testWidgets('form kosong menampilkan validasi dan tidak login', (
    tester,
  ) async {
    await render(tester);
    await tester.tap(find.text('Masuk'));
    await tester.pump();
    expect(find.text('Email tidak boleh kosong'), findsOneWidget);
    verifyNever(service.masuk());
  });
  testWidgets('submit sukses menavigasi ke daftar karyawan', (tester) async {
    when(service.masuk()).thenAnswer((_) async => 'uid-admin');
    await render(tester);
    await tester.enterText(
      find.byType(TextFormField).at(0),
      'admin@company.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'Admin123!');
    await tester.tap(find.text('Masuk'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1));
    expect(find.text('Karyawan'), findsOneWidget);
  });
  testWidgets('menampilkan loading selama login berjalan', (tester) async {
    final completer = Completer<String>();
    when(service.masuk()).thenAnswer((_) => completer.future);
    await render(tester);
    await tester.enterText(
      find.byType(TextFormField).at(0),
      'admin@company.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'Admin123!');
    await tester.tap(find.text('Masuk'));
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    completer.complete('uid-admin');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1));
  });
  testWidgets('menampilkan pesan saat autentikasi gagal', (tester) async {
    when(service.masuk()).thenThrow(const AuthException('Password salah.'));
    await render(tester);
    await tester.enterText(
      find.byType(TextFormField).at(0),
      'admin@company.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'Admin123!');
    await tester.tap(find.text('Masuk'));
    await tester.pump();
    await tester.pump();
    expect(find.text('Password salah.'), findsOneWidget);
  });
}
