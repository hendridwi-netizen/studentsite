import 'package:flutter/material.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard admin')),
      body: const Center(
        child: Text(
          'Selamat datang admin 👩‍🏫',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
