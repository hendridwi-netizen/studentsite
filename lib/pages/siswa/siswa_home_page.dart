import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SiswaHomePage extends StatelessWidget {
  const SiswaHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: const Text('Yayasan Pendidikan Budi Insan Cendikia'),
        actions: const [
          Icon(Icons.search),
          SizedBox(width: 12),
          Icon(Icons.notifications),
          SizedBox(width: 12),
        ],
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .snapshots(),
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snap.hasData || snap.data!.data() == null) {
  return const Center(
    child: Text('Data user belum tersedia'),
  );
}

final userData = snap.data!.data() as Map<String, dynamic>;

if (!userData.containsKey('refId')) {
  return const Center(
    child: Text('Akun siswa belum terhubung ke data siswa'),
  );
}

final String studentId = userData['refId'];

          return StreamBuilder<DocumentSnapshot>(
            stream: FirebaseFirestore.instance
                .collection('students')
                .doc(studentId)
                .snapshots(),
            builder: (context, sSnap) {
              if (!sSnap.hasData) {
                return const Center(child: CircularProgressIndicator());
              }

              if (!sSnap.hasData || sSnap.data!.data() == null) {
  return const Center(
    child: Text('Data siswa belum tersedia'),
  );
}

final siswa = sSnap.data!.data() as Map<String, dynamic>;

              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // ===== HEADER SISWA =====
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          radius: 30,
                          child: Icon(Icons.person, size: 30),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Selamat Belajar,'),
                            Text(
                              siswa['name'],
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text('Kelas: ${siswa['className']}'),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ===== MENU GRID =====
                  const Text(
                    'Data dan Aktivitas',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),

                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 4,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    children: const [
                      _MenuItem(icon: Icons.assignment, label: 'Log Absen'),
                      _MenuItem(icon: Icons.emoji_events, label: 'Sikap'),
                      _MenuItem(icon: Icons.event, label: 'Agenda'),
                      _MenuItem(icon: Icons.photo, label: 'Galeri'),
                      _MenuItem(icon: Icons.people, label: 'Data Guru'),
                      _MenuItem(icon: Icons.group, label: 'Data Siswa'),
                      _MenuItem(icon: Icons.school, label: 'Alumni'),
                    ],
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MenuItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.orange),
        ),
        const SizedBox(height: 6),
        Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
