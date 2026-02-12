import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../login_page.dart';
class OrangTuaHomePage extends StatelessWidget {
  const OrangTuaHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard Orang Tua')),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .snapshots(),
        builder: (context, userSnap) {
          // ===== USER =====
          if (userSnap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final userRaw = userSnap.data?.data();
          if (userRaw == null) {
            return const Center(
              child: Text('Data user orang tua belum ada'),
            );
          }

          final userData = userRaw as Map<String, dynamic>;

          if (!userData.containsKey('refId')) {
            return const Center(
              child: Text('Akun orang tua belum terhubung'),
            );
          }

          final String parentId = userData['refId'];

          return StreamBuilder<DocumentSnapshot>(
            stream: FirebaseFirestore.instance
                .collection('parents')
                .doc(parentId)
                .snapshots(),
            builder: (context, parentSnap) {
              // ===== PARENT =====
              if (parentSnap.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              final parentRaw = parentSnap.data?.data();
              if (parentRaw == null) {
                return const Center(
                  child: Text('Data orang tua belum ada'),
                );
              }

              final parentData =
                  parentRaw as Map<String, dynamic>;

              if (!parentData.containsKey('children')) {
                return const Center(
                  child: Text('Belum ada data anak'),
                );
              }

              final dynamic rawChildren = parentData['children'];

              String studentId;
              if (rawChildren is List && rawChildren.isNotEmpty) {
                studentId = rawChildren.first.toString();
              } else if (rawChildren is String) {
                studentId = rawChildren;
              } else {
                return const Center(
                  child: Text('Format data anak tidak valid'),
                );
              }

              return StreamBuilder<DocumentSnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('students')
                    .doc(studentId)
                    .snapshots(),
                builder: (context, studentSnap) {
                  // ===== STUDENT =====
                  if (studentSnap.connectionState ==
                      ConnectionState.waiting) {
                    return const Center(
                        child: CircularProgressIndicator());
                  }

                  final studentRaw = studentSnap.data?.data();
                  if (studentRaw == null) {
                    return const Center(
                      child: Text('Data siswa belum ada'),
                    );
                  }

                  final siswa =
                      studentRaw as Map<String, dynamic>;

                  // ===== UI FINAL =====
                  return ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      Card(
                        child: ListTile(
                          leading: const Icon(Icons.person),
                          title: Text(parentData['name'] ?? '-'),
                          subtitle: const Text('Orang Tua'),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Card(
                        child: ListTile(
                          leading: const Icon(Icons.school),
                          title: Text(siswa['name'] ?? '-'),
                          subtitle: Text(
                            'Kelas ${siswa['className'] ?? '-'}',
                          ),
                        ),
                      ),
                    const SizedBox(height: 24),

ElevatedButton.icon(
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.red,
  ),
  icon: const Icon(Icons.logout),
  label: const Text('Logout'),
  onPressed: () async {
    await FirebaseAuth.instance.signOut();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  },
),


                    ],
                  );
                  
                },
              );
            },
          );
        },
      ),
    );
  }
}
