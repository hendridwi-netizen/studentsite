import 'package:flutter/material.dart';

class GuruDashboard extends StatelessWidget {
  const GuruDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard Guru')),
      body: const Center(
        child: Text(
          'Selamat datang Guru 👩‍🏫',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
