import 'package:doctor_queue/view/admin/queue/live_now_screen.dart';
import 'package:doctor_queue/view/admin/manage/manage_screen.dart';
import 'package:doctor_queue/view/admin/reports/reports_screen.dart';
import 'package:doctor_queue/view/admin/today/setup_checklist_screen.dart';
import 'package:doctor_queue/view/admin/today/today_screen.dart';
import 'package:doctor_queue/widget/app_bottom_nav.dart';
import 'package:flutter/material.dart';

// ── Sample data (replace with API data) ──
const _firstRun = false; // true = A13 setup checklist instead of Today

/// Admin app after login: 4 tab screens + floating pill nav.
class AdminNavBarScreen extends StatefulWidget {
  const AdminNavBarScreen({super.key});

  @override
  State<AdminNavBarScreen> createState() => _AdminNavBarScreenState();
}

class _AdminNavBarScreenState extends State<AdminNavBarScreen> {
  int _index = 0;

  void _goTo(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // screens scroll behind the floating nav
      body: IndexedStack(
        index: _index,
        children: [
          _firstRun
              ? SetupChecklistScreen(onOpenManage: () => _goTo(2))
              : TodayScreen(onOpenLiveNow: () => _goTo(1)),
          LiveNowScreen(onSeeToday: () => _goTo(0)),
          const ManageScreen(),
          const ReportsScreen(),
        ],
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _index,
        onTap: _goTo,
        items: const [
          AppNavItem(icon: Icons.grid_view_outlined, activeIcon: Icons.grid_view_rounded, label: 'Today'),
          AppNavItem(icon: Icons.format_list_bulleted, label: 'Queue', badge: 2),
          AppNavItem(icon: Icons.local_hospital_outlined, activeIcon: Icons.local_hospital, label: 'Manage'),
          AppNavItem(icon: Icons.bar_chart_outlined, activeIcon: Icons.bar_chart_rounded, label: 'Reports'),
        ],
      ),
    );
  }
}