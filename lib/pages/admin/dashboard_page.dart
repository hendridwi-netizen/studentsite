import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Dashboard',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),

          // Menu cepat
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _MenuCard(title: 'Data Guru', icon: Icons.school, color: Colors.blue),
              _MenuCard(title: 'Data Siswa', icon: Icons.people, color: Colors.green),
              _MenuCard(title: 'Kelas', icon: Icons.class_, color: Colors.purple),
              _MenuCard(title: 'SPP', icon: Icons.payments, color: Colors.orange),
            ],
          ),
        ],
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;

  const _MenuCard({
    required this.title,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      height: 120,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 32),
          const Spacer(),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const Text('Detail →', style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
