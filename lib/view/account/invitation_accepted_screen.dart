import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// A30 · Invitation accepted
class InvitationAcceptedScreen extends StatelessWidget {
  const InvitationAcceptedScreen({super.key});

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
                decoration: BoxDecoration(color: c.primary, shape: BoxShape.circle),
                child: Icon(Icons.check, size: 28, color: c.onPrimary),
              ),
              const SizedBox(height: 10),
              const AppText.display("You're now an Admin", size: 26, textAlign: TextAlign.center),
              const SizedBox(height: 8),
              AppText.body(
                'You can run queues and manage doctors at Kashful General Hospital. Sadia Islam can see that you joined.',
                color: c.textSecondary,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              AppButton(
                title: 'Go to Today',
                onPressed: () => Navigator.pushNamedAndRemoveUntil(context, RoutesName.admin_home_screen, (_) => false),
              ),
            ],
          ),
        ),
      ),
    );
  }
}