import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:owlapp/pages/admin/admin_layout.dart';
import '../services/user_service.dart';
import 'login_page.dart';
//import 'guru_dashboard.dart';
//import 'siswa_dashboard.dart';
//import 'orang_tua_dashboard.dart';
import '../pages/siswa/siswa_dashboard_page.dart';
import '../pages/orangtua/orangtua_dashboard_page.dart';
import '../pages/admin/guru/guru_dashboard_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  @override
  void initState() {
    super.initState();
    _checkLogin();
  }

  Future<void> _checkLogin() async {
    await Future.delayed(const Duration(seconds: 2));

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      // BELUM LOGIN
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    } else {
      // SUDAH LOGIN → CEK ROLE
      final role = await UserService().getUserRole(user.uid);

      if (role == 'admin') {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const AdminLayout()),
        );
      } else if (role == 'guru') {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const GuruDashboardPage()),
        );
      } else if (role == 'siswa') {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const SiswaDashboardPage()),
        );
      } else if (role == 'orang_tua') {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const OrangTuaDashboardPage()),
        );
      } else {
        // Role tidak valid → logout
        await FirebaseAuth.instance.signOut();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginPage()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/icon.gif',
              width: 160,
            ),
            const SizedBox(height: 20),
            const Text(
              'Owl App',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
