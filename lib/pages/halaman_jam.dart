import 'dart:async';

import 'package:flutter/material.dart';

class HalamanJam extends StatefulWidget {
  const HalamanJam({super.key});

  @override
  State<HalamanJam> createState() => _HalamanJamState();
}

class _HalamanJamState extends State<HalamanJam> {
  late final Timer _timer;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    // Timer yang tidak dibatalkan terus menahan callback dan dapat memicu memory leak.
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Jam')),
    body: Center(
      child: RepaintBoundary(
        child: Text(
          '${_now.hour.toString().padLeft(2, '0')}:${_now.minute.toString().padLeft(2, '0')}:${_now.second.toString().padLeft(2, '0')}',
          style: Theme.of(context).textTheme.displayMedium,
        ),
      ),
    ),
  );
}
