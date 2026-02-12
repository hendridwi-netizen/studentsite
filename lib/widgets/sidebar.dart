import 'package:flutter/material.dart';

// Pages
import '../pages/admin/dashboard_page.dart';
import '../pages/admin/aktivitas_page.dart';
import '../pages/admin/absensi_page.dart';
import '../pages/admin/agenda_page.dart';
import '../pages/admin/galeri_page.dart';
import '../pages/admin/guru/guru_list_page.dart';
import '../pages/admin/siswa/siswa_list_page.dart';
import '../pages/admin/kelas/kelas_list_page.dart';
import '../pages/admin/jadwal/jadwal_mapel_page.dart';
import '../pages/admin/jadwal/jadwal_kelas_page.dart';
import '../pages/admin/jadwal/jadwal_pengajar_page.dart';

class Sidebar extends StatelessWidget {
  final Function(Widget) onMenuSelected;

  const Sidebar({super.key, required this.onMenuSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      color: const Color(0xFF6A5AE0),
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: 24),
        children: [

          // ================= HEADER =================
          const ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.school, color: Color(0xFF6A5AE0)),
            ),
            title: Text(
              'Our World Learning',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              'Admin Panel',
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ),

          const Divider(color: Colors.white24),

          // ================= DASHBOARD =================
          _menuItem(
            icon: Icons.dashboard,
            title: 'Dashboard',
            onTap: () => onMenuSelected(const DashboardPage()),
          ),

          const SizedBox(height: 10),

          // ================= AKTIVITAS =================
          _sectionTitle('AKTIVITAS'),

          _menuItem(
            icon: Icons.timeline,
            title: 'Aktivitas',
            onTap: () => onMenuSelected(const AktivitasPage()),
          ),
          _menuItem(
            icon: Icons.how_to_reg,
            title: 'Log Absen',
            onTap: () => onMenuSelected(const AbsensiPage()),
          ),
          _menuItem(
            icon: Icons.calendar_month,
            title: 'Agenda',
            onTap: () => onMenuSelected(const AgendaPage()),
          ),
          _menuItem(
            icon: Icons.photo_library,
            title: 'Galeri',
            onTap: () => onMenuSelected(const GaleriPage()),
          ),

          const SizedBox(height: 10),

          // ================= DATA MASTER =================
          _sectionTitle('DATA MASTER'),

          _menuItem(
            icon: Icons.person_outline,
            title: 'Data Guru',
            onTap: () => onMenuSelected(const GuruListPage()),
          ),
          _menuItem(
            icon: Icons.people_outline,
            title: 'Data Siswa',
            onTap: () => onMenuSelected(const SiswaListPage()),
          ),
          _menuItem(
            icon: Icons.class_,
            title: 'Data Kelas',
            onTap: () => onMenuSelected(const KelasListPage()),
          ),

          const SizedBox(height: 10),

          // ================= JADWAL =================
          _sectionTitle('JADWAL'),

          _menuItem(
            icon: Icons.menu_book,
            title: 'Jadwal Mata Pelajaran',
            onTap: () => onMenuSelected(const JadwalMapelPage()),
          ),
          _menuItem(
            icon: Icons.event_available,
            title: 'Jadwal Kelas',
            onTap: () => onMenuSelected(const JadwalKelasPage()),
          ),
          _menuItem(
            icon: Icons.assignment_ind,
            title: 'Jadwal Pengajar',
            onTap: () => onMenuSelected(const JadwalPengajarPage()),
          ),
        ],
      ),
    );
  }

  // ================= WIDGET HELPER =================

  Widget _menuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      onTap: onTap,
      hoverColor: Colors.white10,
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
