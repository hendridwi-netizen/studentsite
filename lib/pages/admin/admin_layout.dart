import 'package:flutter/material.dart';
import '../../widgets/sidebar.dart';
import '../../widgets/topbar.dart';
import 'dashboard_page.dart';

class AdminLayout extends StatefulWidget {
  const AdminLayout({super.key});

  @override
  State<AdminLayout> createState() => _AdminLayoutState();
}

class _AdminLayoutState extends State<AdminLayout> {
  Widget currentPage = const DashboardPage();

  void changePage(Widget page) {
    setState(() {
      currentPage = page;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Sidebar(onMenuSelected: changePage),
          Expanded(
            child: Column(
              children: [
                const Topbar(), // ← SEKARANG SUDAH ADA
                Expanded(child: currentPage),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
