import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_badge.dart';
import 'package:doctor_queue/widget/app_chip.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/doctor_tile.dart';
import 'package:doctor_queue/widget/empty_state.dart';
import 'package:flutter/material.dart';

// ── Sample data (replace with API data) ──
// day: 0 = today, 1 = tomorrow, 2+ = later this week
const _doctors = [
  (initials: 'AR', name: 'Dr. Arif Rahman', time: 'Today 5:00 PM', fee: '৳800', left: 11, day: 0),
  (initials: 'MA', name: 'Dr. Mahbub Alam', time: 'Today 3:00 PM', fee: '৳800', left: 0, day: 0),
  (initials: 'RK', name: 'Dr. Rokeya Khatun', time: 'Tomorrow 10:00 AM', fee: '৳700', left: 22, day: 1),
  (initials: 'SB', name: 'Dr. Shafiqul Bari', time: 'Wed 6:00 PM', fee: '৳1,000', left: 30, day: 3),
];

const _filters = ['Any day', 'Today', 'Tomorrow', 'This week'];
const _noDoctors = false; // true = department has no sessions this week (P46)

/// P19 · Department doctors. Gets the department name from route arguments.
/// P46 (no doctors this week) = the empty state below.
class DepartmentDoctorsScreen extends StatefulWidget {
  const DepartmentDoctorsScreen({super.key});

  @override
  State<DepartmentDoctorsScreen> createState() => _DepartmentDoctorsScreenState();
}

class _DepartmentDoctorsScreenState extends State<DepartmentDoctorsScreen> {
  int _filter = 0;

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;
    final department = ModalRoute.of(context)?.settings.arguments as String? ?? 'Medicine';

    final list = _doctors.where((d) {
      if (_noDoctors) return false;
      switch (_filter) {
        case 1:
          return d.day == 0;
        case 2:
          return d.day == 1;
        case 3:
          return d.day <= 6;
        default:
          return true;
      }
    }).toList();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(title: department),
            Expanded(
              child: ListView(
                padding: AppSizes.pagePadding,
                children: [
                  // Day filter
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (int i = 0; i < _filters.length; i++)
                        AppChip(
                          title: _filters[i],
                          isSelected: _filter == i,
                          onTap: () => setState(() => _filter = i),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  if (list.isEmpty && _filter == 0)
                  // P46 · no doctor in this department this week
                    EmptyState(
                      icon: Icons.local_hospital_outlined,
                      title: 'No $department sessions right now',
                      text: 'No doctor in this department has sessions in the next 7 days. Check back later or call the front desk.',
                      buttonText: 'See other departments',
                      onPressed: () => Navigator.pop(context),
                      secondaryButtonText: 'Call front desk',
                      onSecondaryPressed: () {}, // TODO: call the hospital number (url_launcher)
                    )
                  else if (list.isEmpty)
                  // Only the picked day is empty
                    EmptyState(
                      icon: Icons.calendar_today_outlined,
                      title: 'No sessions ${_filters[_filter].toLowerCase()}',
                      text: 'Try another day.',
                      buttonText: 'Show any day',
                      onPressed: () => setState(() => _filter = 0),
                    )
                  else ...[
                      AppText.small('${list.length} doctor${list.length == 1 ? '' : 's'}'),
                      for (final d in list)
                        DoctorTile(
                          initials: d.initials,
                          name: d.name,
                          subtitle: department,
                          meta: '${d.time} · ${d.fee}',
                          // Full sessions are shown, not hidden
                          trailing: d.left == 0
                              ? AppBadge(text: 'Full', backgroundColor: c.errorBackground, foregroundColor: c.error)
                              : AppBadge(text: '${d.left} left'),
                          onTap: () => Navigator.pushNamed(context, RoutesName.doctor_detail_screen),
                        ),
                    ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}