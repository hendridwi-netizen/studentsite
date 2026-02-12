import 'package:flutter/material.dart';

class SiswaDashboard extends StatelessWidget {
  const SiswaDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard Siswa')),
      body: const Center(
        child: Text(
          'Selamat datang Siswa 👩‍🏫',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
