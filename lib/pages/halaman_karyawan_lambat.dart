import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../logic/karyawan_notifier.dart';
import '../services/auth_service.dart';

class HalamanKaryawanLambat extends StatefulWidget {
  const HalamanKaryawanLambat({super.key});

  @override
  State<HalamanKaryawanLambat> createState() => _HalamanKaryawanLambatState();
}

class _HalamanKaryawanLambatState extends State<HalamanKaryawanLambat> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final daftar = context
        .watch<KaryawanNotifier>()
        .semua
        .where((k) => k.nama.toLowerCase().contains(_query.toLowerCase()))
        .toList();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Karyawan (Lambat)'),
        actions: [
          IconButton(
            tooltip: 'Keluar',
            onPressed: () async {
              await context.read<AuthService>().keluar();
              if (context.mounted) Navigator.pushReplacementNamed(context, '/');
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Column(
        children: [
          TextField(onChanged: (value) => setState(() => _query = value)),
          Expanded(
            child: ListView(
              children: [
                for (final k in daftar)
                  ListTile(
                    leading: Image.network(k.fotoUrl, width: 48, height: 48),
                    title: Text(k.nama),
                    subtitle: Text(k.divisi),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
