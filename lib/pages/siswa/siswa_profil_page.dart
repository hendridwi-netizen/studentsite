import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SiswaProfilPage extends StatelessWidget {
  const SiswaProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Saya'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 40,
                  child: Icon(Icons.person, size: 40),
                ),
                const SizedBox(height: 8),
                Text(
                  user?.email ?? '-',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const ListTile(
            leading: Icon(Icons.favorite),
            title: Text('Kegemaran'),
            subtitle: Text('Membaca, Olahraga'),
          ),
          const ListTile(
            leading: Icon(Icons.home),
            title: Text('Tempat Tinggal'),
            subtitle: Text('depok'),
          ),
          const ListTile(
            leading: Icon(Icons.school),
            title: Text('Sekolah'),
            subtitle: Text('BCI SChool'),
          ),

          const SizedBox(height: 24),

          ElevatedButton.icon(
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Navigator.pop(context);
            },
            icon: const Icon(Icons.logout),
            label: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
