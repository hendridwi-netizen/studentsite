import 'package:flutter/material.dart';

class SiswaBantuanPage extends StatelessWidget {
  const SiswaBantuanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bantuan'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Pertanyaan Umum',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          const ExpansionTile(
            title: Text('Bagaimana cara menggunakan aplikasi?'),
            children: [
              Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'login dan jalankan aplikasinya.',
                ),
              ),
            ],
          ),
          const ExpansionTile(
            title: Text('Saya lupa password'),
            children: [
              Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Silakan hubungi admin sekolah atau gunakan fitur lupa password.',
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // ================= EMAIL KAMI =================
          const Text(
            'Hubungi Kami',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          Card(
            child: ListTile(
              leading: const Icon(Icons.email),
              title: const Text('Email Kami'),
              subtitle: const Text('admin@bcischool.sch.id'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // nanti bisa pakai url_launcher
              },
            ),
          ),
        ],
      ),
    );
  }
}
