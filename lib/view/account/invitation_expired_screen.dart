import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// A31 · Invitation expired (codes last 3 days)
class InvitationExpiredScreen extends StatelessWidget {
  const InvitationExpiredScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppSizes.donePadding,
          child: Column(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(color: c.errorBackground, shape: BoxShape.circle),
                child: Icon(Icons.priority_high, size: 26, color: c.error),
              ),
              const SizedBox(height: 10),
              const AppText.display('This invitation has expired', size: 26, textAlign: TextAlign.center),
              const SizedBox(height: 8),
              AppText.body(
                'Invitations last 3 days. Ask Sadia Islam (super admin) to send a new one. You can keep using the app as a patient.',
                color: c.textSecondary,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              AppButton(
                title: 'Continue as patient',
                onPressed: () => Navigator.pushNamedAndRemoveUntil(context, RoutesName.home_screen, (_) => false),
              ),
            ],
          ),
        ),
      ),
    );
  }
}