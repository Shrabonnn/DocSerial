import 'package:doctor_queue/view/bookings/bookings_screen.dart';
import 'package:doctor_queue/view/doctors/doctors_screen.dart';
import 'package:doctor_queue/view/home/home_screen.dart';
import 'package:doctor_queue/view/profile/profile_screen.dart';
import 'package:doctor_queue/widget/app_bottom_nav.dart';
import 'package:flutter/material.dart';

/// Patient app after login: 4 tab screens + floating pill nav.
/// Open a tab directly with: pushNamed(RoutesName.home_screen, arguments: 2)
class NavBarScreen extends StatefulWidget {
  const NavBarScreen({super.key});

  @override
  State<NavBarScreen> createState() => _NavBarScreenState();
}

class _NavBarScreenState extends State<NavBarScreen> {
  int _index = 0;
  bool _readArgs = false;

  // Read the starting tab from route arguments (only once)
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_readArgs) return;
    _readArgs = true;

    final tab = ModalRoute.of(context)?.settings.arguments;
    if (tab is int) _index = tab; // 0 Home, 1 Doctors, 2 Bookings, 3 Profile
  }

  void _goTo(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // screens scroll behind the floating nav
      // IndexedStack keeps each tab's scroll position when switching.
      body: IndexedStack(
        index: _index,
        children: [
          HomeScreen(onSearchTap: () => _goTo(1), onBookingsTap: () => _goTo(2)),
          const DoctorsScreen(),
          BookingsScreen(onFindDoctor: () => _goTo(1)),
          const ProfileScreen(),
        ],
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _index,
        onTap: _goTo,
        items: const [
          AppNavItem(icon: Icons.home_outlined, activeIcon: Icons.home_rounded, label: 'Home'),
          AppNavItem(icon: Icons.medical_services_outlined, activeIcon: Icons.medical_services, label: 'Doctors'),
          AppNavItem(icon: Icons.confirmation_number_outlined, activeIcon: Icons.confirmation_number, label: 'Bookings', badge: 1),
          AppNavItem(icon: Icons.person_outline, activeIcon: Icons.person, label: 'Profile'),
        ],
      ),
    );
  }
}