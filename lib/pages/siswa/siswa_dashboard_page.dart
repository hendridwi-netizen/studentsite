import 'package:flutter/material.dart';
import 'siswa_home_page.dart';
import 'siswa_akademik_page.dart';
//import 'siswa_absen_page.dart';
import 'siswa_bantuan_page.dart';
import 'siswa_profil_page.dart';

class SiswaDashboardPage extends StatefulWidget {
  const SiswaDashboardPage({super.key});

  @override
  State<SiswaDashboardPage> createState() => _SiswaDashboardPageState();
}

class _SiswaDashboardPageState extends State<SiswaDashboardPage> {
  int _index = 0;

  final pages = const [
    SiswaHomePage(),
    SiswaAkademikPage(),
    //SiswaAbsenPage(),
    SiswaBantuanPage(),
    SiswaProfilPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Akademik'),
         // BottomNavigationBarItem(icon: Icon(Icons.fingerprint), label: 'Absen'),
          BottomNavigationBarItem(icon: Icon(Icons.help), label: 'Bantuan'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
