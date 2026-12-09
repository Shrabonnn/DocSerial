import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_snackbar.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_text_field.dart';
import 'package:flutter/material.dart';

/// A27 · Invite staff (super admin only)
Future<void> showInviteStaffSheet(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    showDragHandle: true,
    isScrollControlled: true, // lets the sheet move above the keyboard
    builder: (sheetContext) {
      final c = sheetContext.Appcolor;

      return SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20, 0, 20, 22 + MediaQuery.viewInsetsOf(sheetContext).bottom),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppText.title('Invite staff', size: 20),
              const SizedBox(height: 4),
              AppText.body(
                "We'll email them a 6-digit code. When they sign up or log in with this email, they'll see your invitation and enter the code to accept.",
                color: c.textSecondary,
              ),
              const SizedBox(height: 14),
              const AppTextField(
                label: 'Work email',
                hint: 'e.g. tania@kashful.org',
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(child: AppText.body('Role', color: c.textSecondary)),
                  const AppText.body('Admin', fontWeight: FontWeight.w600),
                ],
              ),
              const SizedBox(height: 10),
              const AppText.small(
                "Admins can run queues and edit doctors, departments and schedules. They can't invite or remove staff.",
              ),
              const SizedBox(height: 14),
              AppButton(
                title: 'Send invitation',
                onPressed: () {
                  // TODO: call invite API first
                  Navigator.pop(sheetContext);
                  AppSnackBar.show(context, 'Invitation sent', type: SnackType.success);
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}