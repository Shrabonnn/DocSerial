import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/view/admin/staff/staff_list.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_snackbar.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/confirm_sheet.dart';
import 'package:doctor_queue/widget/key_value_card.dart';
import 'package:flutter/material.dart';

/// A28 · Staff member. Buttons change with the status:
/// active → Turn off · invited → Resend / Cancel · off → Turn on
///
///   pushNamed(RoutesName.staff_member_screen, arguments: staffMember)
class StaffMemberScreen extends StatelessWidget {
  const StaffMemberScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;
    final s = ModalRoute.of(context)!.settings.arguments as StaffMember;

    // Back to the list with a message
    void leave(String message) {
      Navigator.pop(context);
      AppSnackBar.show(context, message, type: SnackType.success);
    }

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(title: s.name),
            Expanded(
              child: ListView(
                padding: AppSizes.pagePadding,
                children: [
                  KeyValueCard(
                    rows: [
                      KeyValueRow(label: 'Email', value: s.email),
                      const KeyValueRow(label: 'Role', value: 'Admin'),
                      if (s.status == StaffStatus.active) ...const [
                        KeyValueRow(label: 'Joined', value: '2 Oct 2026'),
                        KeyValueRow(label: 'Last active', value: 'Today, 8:40 AM'),
                      ] else
                        KeyValueRow(label: 'Status', value: s.info),
                    ],
                  ),
                  const SizedBox(height: 14),

                  if (s.status == StaffStatus.active) ...[
                    AppButton(
                      title: 'Turn off access',
                      backgroundColor: c.errorBackground,
                      foregroundColor: c.error,
                      onPressed: () => showConfirmSheet(
                        context,
                        title: 'Turn off access for ${s.name}?',
                        text: 'They will be logged out on every device.',
                        dangerText: 'Turn off access',
                        onDanger: () => leave('Access turned off'),
                        cancelText: 'Keep access',
                      ),
                    ),
                    const SizedBox(height: 10),
                    const AppText.small(
                      'Turning off access logs them out on every device and makes the account a patient account again. Their past queue actions stay in reports.',
                    ),
                  ],

                  if (s.status == StaffStatus.invited) ...[
                    AppButton(title: 'Resend invitation', onPressed: () => leave('Invitation sent again')),
                    const SizedBox(height: 12),
                    AppButton(
                      title: 'Cancel invitation',
                      backgroundColor: c.errorBackground,
                      foregroundColor: c.error,
                      onPressed: () => leave('Invitation cancelled'),
                    ),
                  ],

                  if (s.status == StaffStatus.off)
                    AppButton(title: 'Turn on access', onPressed: () => leave('Access turned on')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}