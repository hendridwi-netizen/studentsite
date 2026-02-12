import 'package:flutter/material.dart';
import 'guru_absen_page.dart';

class GuruDashboardPage extends StatelessWidget {
  const GuruDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Guru'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.check_circle),
              title: const Text('Input Absensi'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const GuruAbsenPage(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}