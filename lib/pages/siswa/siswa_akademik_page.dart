import 'package:flutter/material.dart';

class SiswaAkademikPage extends StatelessWidget {
  const SiswaAkademikPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Akademik'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          // ================= ANGGOTA KELAS =================
          Text(
            'Anggota Kelas',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),

          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.person),
                  title: Text('Tedjo'),
                ),
                ListTile(
                  leading: Icon(Icons.person),
                  title: Text('Ahmad'),
                ),
                ListTile(
                  leading: Icon(Icons.person),
                  title: Text('Siti'),
                ),
              ],
            ),
          ),

          SizedBox(height: 24),

          // ================= JADWAL PELAJARAN =================
          Text(
            'Jadwal Pelajaran',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),

          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.schedule),
                  title: Text('Senin'),
                  subtitle: Text('Matematika, Bahasa Indonesia'),
                ),
                ListTile(
                  leading: Icon(Icons.schedule),
                  title: Text('Selasa'),
                  subtitle: Text('IPA, IPS'),
                ),
                ListTile(
                  leading: Icon(Icons.schedule),
                  title: Text('Rabu'),
                  subtitle: Text('Bahasa Inggris'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
