import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'logic/karyawan_notifier.dart';
import 'pages/halaman_jam.dart';
import 'pages/halaman_daftar.dart';
import 'pages/halaman_karyawan.dart';
import 'pages/halaman_karyawan_lambat.dart';
import 'pages/halaman_login.dart';
import 'services/auth_repository.dart';
import 'services/auth_service.dart';

void main() => runApp(const HrApp());

class HrApp extends StatelessWidget {
  const HrApp({super.key, this.repo});

  final AuthRepository? repo;

  @override
  Widget build(BuildContext context) => MultiProvider(
    providers: [
      Provider<AuthService>(
        create: (_) => AuthService(repo: repo ?? FakeAuthRepository()),
      ),
      ChangeNotifierProvider<KaryawanNotifier>(
        create: (_) => KaryawanNotifier()..isiDataContoh(),
      ),
    ],
    child: MaterialApp(
      title: 'HR Mini',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF184892)),
        useMaterial3: true,
      ),
      routes: {
        '/': (_) => const HalamanLogin(),
        '/daftar': (_) => const HalamanDaftar(),
        '/karyawan': (_) => const HalamanKaryawan(),
        '/karyawan-lambat': (_) => const HalamanKaryawanLambat(),
        '/jam': (_) => const HalamanJam(),
      },
    ),
  );
}
