import 'package:flutter/material.dart';

class OrangTuaDashboard extends StatelessWidget {
  const OrangTuaDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard orangtua')),
      body: const Center(
        child: Text(
          'Selamat datang orang tua Siswa 👩‍🏫',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
