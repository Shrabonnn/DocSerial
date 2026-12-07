import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_badge.dart';
import 'package:doctor_queue/widget/app_divider.dart';
import 'package:doctor_queue/widget/app_search_field.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/doctor_tile.dart';
import 'package:doctor_queue/widget/empty_state.dart';
import 'package:doctor_queue/widget/section_header.dart';
import 'package:flutter/material.dart';

import '../../routes/routes_name.dart';

// ── Sample data (replace with API data) ──
const _doctors = [
  (initials: 'AR', name: 'Dr. Arif Rahman', dept: 'Medicine', days: 'Sun, Mon, Tue, Thu', fee: '৳800', left: 11),
  (initials: 'MA', name: 'Dr. Mahbub Alam', dept: 'Medicine', days: 'Sun, Wed', fee: '৳800', left: 0),
  (initials: 'NJ', name: 'Dr. Nusrat Jahan', dept: 'Cardiology', days: 'Sun, Tue, Thu', fee: '৳1,000', left: 8),
  (initials: 'TH', name: 'Dr. Tanvir Hasan', dept: 'Child Health', days: 'Sat, Mon, Wed', fee: '৳800', left: 4),
  (initials: 'FA', name: 'Dr. Farhana Akter', dept: 'Gynae & Obstetrics', days: 'Sat, Tue', fee: '৳900', left: 14),
  (initials: 'KI', name: 'Dr. Kamrul Islam', dept: 'Orthopaedics', days: 'Wed, Sat', fee: '৳1,000', left: 25),
  (initials: 'SS', name: 'Dr. Sharmin Sultana', dept: 'Skin & VD', days: 'Mon, Thu', fee: '৳700', left: 20),
];

const _departments = [
  (name: 'Medicine', count: 8),
  (name: 'Cardiology', count: 4),
  (name: 'Child Health', count: 5),
  (name: 'Gynae & Obstetrics', count: 6),
  (name: 'Orthopaedics', count: 3),
  (name: 'Skin & VD', count: 2),
  (name: 'ENT', count: 3),
  (name: 'Eye', count: 2),
  (name: 'Neurology', count: 2),
];

/// P18 · Search & departments  (P45 = no results)
class DoctorsScreen extends StatefulWidget {
  const DoctorsScreen({super.key});

  @override
  State<DoctorsScreen> createState() => _DoctorsScreenState();
}

class _DoctorsScreenState extends State<DoctorsScreen> {
  final _searchC = TextEditingController();

  @override
  void dispose() {
    _searchC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;
    final query = _searchC.text.trim().toLowerCase();

    // Match by doctor name or department
    final results = _doctors
        .where((d) => query.isNotEmpty && (d.name.toLowerCase().contains(query) || d.dept.toLowerCase().contains(query)))
        .toList();

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          const AppTopBar(title: 'Doctors', showBack: false),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 4, AppSizes.screenPadding, AppSizes.navBarSpace),
              children: [
                AppSearchField(controller: _searchC, onChanged: (_) => setState(() {})),

                if (query.isNotEmpty && results.isEmpty)
                  EmptyState(
                    icon: Icons.search,
                    title: 'No doctors match "${_searchC.text.trim()}"',
                    text: "Try a doctor's name or a department. This hospital may not have that specialty.",
                    buttonText: 'Browse departments',
                    onPressed: () => setState(_searchC.clear),
                  )
                else ...[
                  if (query.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    AppText.small('${results.length} doctor${results.length == 1 ? '' : 's'} match "${_searchC.text.trim()}"'),
                    for (final d in results)
                      DoctorTile(
                        initials: d.initials,
                        name: d.name,
                        subtitle: d.dept,
                        meta: '${d.days} · ${d.fee}',
                        trailing: d.left == 0
                            ? AppBadge(text: 'Full', backgroundColor: c.errorBackground, foregroundColor: c.error)
                            : AppBadge(text: '${d.left} left'),
                        onTap: () => Navigator.pushNamed(context, RoutesName.doctor_detail_screen),
                        // TODO: open Doctor detail
                      ),
                  ],

                  const SectionHeader(title: 'Departments'),
                  for (final dept in _departments) ...[
                    _DepartmentRow(
                      name: dept.name, count: dept.count,
                      onTap: () => Navigator.pushNamed(context, RoutesName.department_doctors_screen, arguments: dept.name),), // TODO: open Department
                    const AppDivider(),
                  ],
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DepartmentRow extends StatelessWidget {
  const _DepartmentRow({required this.name, required this.count, required this.onTap});

  final String name;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Icon(Icons.local_hospital_outlined, size: 20, color: c.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.body(name, fontWeight: FontWeight.w600),
                  AppText.small('$count doctors'),
                ],
              ),
            ),
            Icon(Icons.chevron_right, size: 20, color: c.textSecondary),
          ],
        ),
      ),
    );
  }
}
