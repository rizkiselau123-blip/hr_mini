import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../logic/karyawan_notifier.dart';
import '../models/karyawan.dart';
import '../services/auth_service.dart';

class HalamanKaryawan extends StatelessWidget {
  const HalamanKaryawan({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Karyawan'),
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
    body: const Column(
      children: [
        _KolomCari(),
        Expanded(child: _DaftarKaryawan()),
      ],
    ),
  );
}

class _KolomCari extends StatelessWidget {
  const _KolomCari();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(16),
    child: TextField(
      decoration: const InputDecoration(
        prefixIcon: Icon(Icons.search),
        labelText: 'Cari karyawan',
        border: OutlineInputBorder(),
      ),
      onChanged: (q) => context.read<KaryawanNotifier>().setSearch(q),
    ),
  );
}

class _DaftarKaryawan extends StatelessWidget {
  const _DaftarKaryawan();

  @override
  Widget build(BuildContext context) {
    final daftar = context.watch<KaryawanNotifier>().daftarTerfilter;
    if (daftar.isEmpty) {
      return const Center(child: Text('Karyawan tidak ditemukan'));
    }
    return ListView.builder(
      itemCount: daftar.length,
      itemExtent: 72,
      itemBuilder: (context, index) => _KaryawanTile(karyawan: daftar[index]),
    );
  }
}

class _KaryawanTile extends StatelessWidget {
  const _KaryawanTile({required this.karyawan});
  final Karyawan karyawan;

  @override
  Widget build(BuildContext context) => ListTile(
    key: ValueKey(karyawan.nik),
    leading: CachedNetworkImage(
      imageUrl: karyawan.fotoUrl,
      width: 48,
      height: 48,
      memCacheWidth: 144,
      fit: BoxFit.cover,
      imageBuilder: (context, image) => CircleAvatar(backgroundImage: image),
      placeholder: (context, url) =>
          const CircleAvatar(child: Icon(Icons.person)),
      errorWidget: (context, url, error) =>
          const CircleAvatar(child: Icon(Icons.person)),
    ),
    title: Text(karyawan.nama),
    subtitle: Text(karyawan.divisi),
    trailing: Text(karyawan.nik),
  );
}
