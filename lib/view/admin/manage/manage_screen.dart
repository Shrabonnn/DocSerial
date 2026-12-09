import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/view/admin/manage/delete_doctor_sheet.dart';
import 'package:doctor_queue/view/admin/staff/staff_list.dart';
import 'package:doctor_queue/widget/app_badge.dart';
import 'package:doctor_queue/widget/app_icon_box.dart';
import 'package:doctor_queue/widget/app_search_field.dart';
import 'package:doctor_queue/widget/app_segmented_tabs.dart';
import 'package:doctor_queue/widget/app_snackbar.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/confirm_sheet.dart';
import 'package:doctor_queue/widget/doctor_tile.dart';
import 'package:doctor_queue/widget/empty_state.dart';
import 'package:doctor_queue/widget/row_actions_menu.dart';
import 'package:flutter/material.dart';

// ── Sample data (replace with API data) ──
const _isSuperAdmin = true; // false = A26, no Staff tab
const _noDoctors = false; // true = A14
const _noDepartments = false; // true = A15

enum _Status { featured, active, onLeave }

typedef _Doctor = ({String initials, String name, String dept, String fee, int bookings, _Status status});

const List<_Doctor> _sampleDoctors = [
  (initials: 'NJ', name: 'Dr. Nusrat Jahan', dept: 'Cardiology', fee: 'Fee ৳1,000', bookings: 31, status: _Status.featured),
  (initials: 'AR', name: 'Dr. Arif Rahman', dept: 'Medicine', fee: 'Fee ৳800', bookings: 23, status: _Status.active),
  (initials: 'FA', name: 'Dr. Farhana Akter', dept: 'Gynae & Obstetrics', fee: 'Fee ৳900', bookings: 18, status: _Status.active),
  (initials: 'TH', name: 'Dr. Tanvir Hasan', dept: 'Child Health', fee: 'Fee ৳800', bookings: 26, status: _Status.active),
  (initials: 'SS', name: 'Dr. Sharmin Sultana', dept: 'Skin & VD', fee: 'Fee ৳700', bookings: 10, status: _Status.onLeave),
  (initials: 'KI', name: 'Dr. Kamrul Islam', dept: 'Orthopaedics', fee: 'Fee ৳1,000', bookings: 0, status: _Status.active),
];

const _departments = [
  (name: 'Medicine', doctors: 8),
  (name: 'Cardiology', doctors: 4),
  (name: 'Child Health', doctors: 5),
  (name: 'Gynae & Obstetrics', doctors: 6),
  (name: 'Orthopaedics', doctors: 3),
  (name: 'Skin & VD', doctors: 2),
  (name: 'ENT', doctors: 3),
  (name: 'Eye', doctors: 2),
  (name: 'Neurology', doctors: 2),
];

/// Manage tab
/// A07 Doctors · A09 Departments · A14, A15 empty · A16 row menu · A18–A21 delete · A25, A26 staff
class ManageScreen extends StatefulWidget {
  const ManageScreen({super.key});

  @override
  State<ManageScreen> createState() => _ManageScreenState();
}

class _ManageScreenState extends State<ManageScreen> {
  int _tab = 0; // 0 Doctors, 1 Depts, 2 Schedules, 3 Staff
  final List<_Doctor> _doctors = _noDoctors ? [] : [..._sampleDoctors];

  void _open(String route, [Object? arguments]) => Navigator.pushNamed(context, route, arguments: arguments);

  // A doctor needs a department, so check that first
  void _addDoctor() {
    if (_noDepartments) {
      setState(() => _tab = 1);
    } else {
      _open(RoutesName.add_doctor_screen);
    }
  }

  void _addDepartment() {} // TODO: no design yet

  // A20 · Deleted, with Undo
  void _deleteDoctor(_Doctor d) {
    final index = _doctors.indexOf(d);
    setState(() => _doctors.removeAt(index));
    AppSnackBar.show(
      context,
      '${d.name} deleted',
      actionText: 'Undo',
      onAction: () {
        if (mounted) setState(() => _doctors.insert(index.clamp(0, _doctors.length), d));
      },
    );
  }

  void _hideDoctor(_Doctor d) => AppSnackBar.show(context, '${d.name} hidden from patients', type: SnackType.success);

  void _askDeleteDoctor(_Doctor d) {
    showDeleteDoctorSheet(
      context,
      name: d.name,
      bookings: d.bookings,
      onDelete: () => _deleteDoctor(d),
      onHide: () => _hideDoctor(d),
      onCancelSessions: () => AppSnackBar.show(context, 'Sessions cancelled, patients notified', type: SnackType.success),
    );
  }

  // A21 · A department with doctors can't be deleted
  void _askDeleteDepartment(String name, int doctors) {
    showConfirmSheet(
      context,
      title: '$name still has $doctors doctors',
      text: 'Move them to another department or delete them first. Then you can delete $name.',
      primaryText: 'Move $doctors doctors',
      onPrimary: () {}, // TODO: no design yet
    );
  }

  @override
  Widget build(BuildContext context) {
    final showAdd = (_tab == 0 && _doctors.isNotEmpty) || (_tab == 1 && !_noDepartments);

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          AppTopBar(
            title: 'Manage',
            showBack: false,
            action: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppIconBox(icon: Icons.settings_outlined, onTap: () => _open(RoutesName.queue_rules_screen)),
                if (showAdd) ...[
                  const SizedBox(width: 8),
                  AppIconBox(icon: Icons.add, onTap: _tab == 0 ? _addDoctor : _addDepartment),
                ],
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.screenPadding),
            child: AppSegmentedTabs(
              tabs: const ['Doctors', 'Depts', 'Schedules', if (_isSuperAdmin) 'Staff'],
              currentIndex: _tab,
              onChanged: (i) => setState(() => _tab = i),
            ),
          ),
          Expanded(
            child: ListView(
              key: ValueKey(_tab), // each tab starts from the top
              padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 12, AppSizes.screenPadding, AppSizes.navBarSpace),
              children: switch (_tab) {
                0 => _doctors.isEmpty ? [_doctorsEmpty()] : _doctorsTab(),
                1 => _noDepartments ? [_departmentsEmpty()] : _departmentsTab(),
                2 => _doctors.isEmpty ? [_doctorsEmpty()] : _schedulesTab(),
                _ => const [StaffList()], // A25
              },
            ),
          ),
        ],
      ),
    );
  }

  // A14
  Widget _doctorsEmpty() {
    return EmptyState(
      icon: Icons.medical_services_outlined,
      title: 'No doctors yet',
      text: 'Add a doctor to start taking bookings. Patients see a doctor once you set their weekly schedule.',
      buttonText: 'Add doctor',
      onPressed: _addDoctor,
    );
  }

  // A15
  Widget _departmentsEmpty() {
    return EmptyState(
      icon: Icons.local_hospital_outlined,
      title: 'Add a department first',
      text: 'Every doctor belongs to a department, like Medicine or Child Health. Patients browse by department too.',
      buttonText: 'Add department',
      onPressed: _addDepartment,
    );
  }

  // A07 + A16
  List<Widget> _doctorsTab() {
    final c = context.Appcolor;

    return [
      const AppSearchField(hint: 'Search doctors'),
      const SizedBox(height: 4),
      for (final d in _doctors)
        DoctorTile(
          initials: d.initials,
          name: d.name,
          subtitle: d.dept,
          meta: d.fee,
          onTap: () => _open(RoutesName.edit_doctor_screen),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              switch (d.status) {
                _Status.featured => AppBadge(text: 'Featured', backgroundColor: c.textPrimary, foregroundColor: c.cardBackground),
                _Status.active => const AppBadge(text: 'Active'),
                _Status.onLeave => AppBadge(text: 'On leave', backgroundColor: c.warningBackground, foregroundColor: c.warningText),
              },
              RowActionsMenu(
                actions: [
                  RowAction(
                    icon: Icons.edit_outlined,
                    title: 'Edit details',
                    onTap: () => _open(RoutesName.edit_doctor_screen),
                  ),
                  RowAction(
                    icon: Icons.calendar_today_outlined,
                    title: 'Weekly schedule',
                    onTap: () => _open(RoutesName.weekly_schedule_screen, d.name),
                  ),
                  RowAction(
                    icon: Icons.visibility_off_outlined,
                    title: 'Hide from patients',
                    onTap: () => _hideDoctor(d),
                  ),
                  RowAction(
                    icon: Icons.delete_outline,
                    title: 'Delete doctor',
                    isDanger: true,
                    onTap: () => _askDeleteDoctor(d),
                  ),
                ],
              ),
            ],
          ),
        ),
    ];
  }

  // A09
  List<Widget> _departmentsTab() {
    final c = context.Appcolor;

    return [
      for (final d in _departments)
        Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(border: Border(bottom: BorderSide(color: c.line))),
          child: Row(
            children: [
              Icon(Icons.local_hospital_outlined, size: 20, color: c.textPrimary),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText.body(d.name, fontWeight: FontWeight.w600, maxLines: 1),
                    AppText.small('${d.doctors} doctors'),
                  ],
                ),
              ),
              RowActionsMenu(
                actions: [
                  RowAction(icon: Icons.edit_outlined, title: 'Edit name', onTap: () {}), // TODO: no design yet
                  RowAction(
                    icon: Icons.delete_outline,
                    title: 'Delete department',
                    isDanger: true,
                    onTap: () => _askDeleteDepartment(d.name, d.doctors),
                  ),
                ],
              ),
            ],
          ),
        ),
    ];
  }

  // Pick a doctor → A10, or A22 when there are no sessions
  List<Widget> _schedulesTab() {
    return [
      for (final d in _doctors)
        DoctorTile(
          initials: d.initials,
          name: d.name,
          subtitle: d.dept,
          trailing: Icon(Icons.chevron_right, size: 18, color: context.Appcolor.textSecondary),
          onTap: () => _open(RoutesName.weekly_schedule_screen, d.name),
        ),
    ];
  }
}