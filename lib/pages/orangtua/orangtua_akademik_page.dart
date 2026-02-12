import 'package:flutter/material.dart';

class OrangTuaAkademikPage extends StatelessWidget {
  const OrangTuaAkademikPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Akademik Anak'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text(
            'Anggota Kelas',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),

          Card(
            child: Column(
              children: [
                ListTile(title: Text('Tedjo')),
                ListTile(title: Text('Ahmad')),
                ListTile(title: Text('Siti')),
              ],
            ),
          ),

          SizedBox(height: 24),

          Text(
            'Jadwal Pelajaran',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),

          Card(
            child: Column(
              children: [
                ListTile(
                  title: Text('Senin'),
                  subtitle: Text('Matematika, Bahasa Indonesia'),
                ),
                ListTile(
                  title: Text('Selasa'),
                  subtitle: Text('IPA, IPS'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
