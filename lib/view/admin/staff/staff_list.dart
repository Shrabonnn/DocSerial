import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/view/admin/staff/invite_staff_sheet.dart';
import 'package:doctor_queue/widget/app_badge.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/doctor_tile.dart';
import 'package:flutter/material.dart';

enum StaffStatus { superAdmin, active, invited, off }

typedef StaffMember = ({String initials, String name, String info, String email, StaffStatus status});

// ── Sample data (replace with API data) ──
const List<StaffMember> _staff = [
  (initials: 'SI', name: 'Sadia Islam (you)', info: 'Last active now', email: 'sadia@kashful.org', status: StaffStatus.superAdmin),
  (initials: 'MH', name: 'Mahmud Hasan', info: 'Admin · last active 2 h ago', email: 'mahmud@kashful.org', status: StaffStatus.active),
  (initials: 'TR', name: 'tania@kashful.org', info: 'Invited 30 Nov · waiting to accept', email: 'tania@kashful.org', status: StaffStatus.invited),
  (initials: 'KB', name: 'Kamal Bhuiyan', info: 'Turned off 12 Nov', email: 'kamal@kashful.org', status: StaffStatus.off),
];

/// A25 · Staff — used in Manage → Staff and in the Staff page.
class StaffList extends StatelessWidget {
  const StaffList({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final s in _staff)
          DoctorTile(
            initials: s.initials,
            name: s.name,
            meta: s.info,
            trailing: switch (s.status) {
              StaffStatus.superAdmin => AppBadge(text: 'Super admin', backgroundColor: c.textPrimary, foregroundColor: c.cardBackground),
              StaffStatus.active => const AppBadge(text: 'Active'),
              StaffStatus.invited => AppBadge(text: 'Invited', backgroundColor: c.warningBackground, foregroundColor: c.warningText),
              StaffStatus.off => AppBadge(text: 'Off', backgroundColor: c.line, foregroundColor: c.textSecondary),
            },
            // The super admin can't be turned off
            onTap: s.status == StaffStatus.superAdmin
                ? null
                : () => Navigator.pushNamed(context, RoutesName.staff_member_screen, arguments: s),
          ),
        const SizedBox(height: 16),
        AppButton(title: 'Invite staff', icon: Icons.mail_outline, onPressed: () => showInviteStaffSheet(context)),
        const SizedBox(height: 10),
        const AppText.small('Invited people get access only after they sign up or log in with that email and accept.'),
      ],
    );
  }
}