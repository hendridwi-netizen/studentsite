import 'package:flutter/material.dart';
import 'orangtua_home_page.dart';
import 'orangtua_akademik_page.dart';
import 'orangtua_absen_page.dart';
import 'orangtua_agenda_page.dart';

class OrangTuaDashboardPage extends StatefulWidget {
  const OrangTuaDashboardPage({super.key});

  @override
  State<OrangTuaDashboardPage> createState() => _OrangTuaDashboardPageState();
}

class _OrangTuaDashboardPageState extends State<OrangTuaDashboardPage> {
  int _index = 0;

  final pages = const [
    OrangTuaHomePage(),
    OrangTuaAkademikPage(),
    OrangTuaAbsenPage(),
    OrangTuaAgendaPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_index],
      bottomNavigationBar: BottomNavigationBar(
  type: BottomNavigationBarType.fixed, // ← WAJIB
  currentIndex: _index,
  onTap: (i) => setState(() => _index = i),
  items: const [
    BottomNavigationBarItem(
      icon: Icon(Icons.home),
      label: 'Dashboard',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.school),
      label: 'Akademik',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.event_available),
      label: 'Absen',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.calendar_today),
      label: 'Agenda',
    ),
        ],
      ),
    );
  }
}
