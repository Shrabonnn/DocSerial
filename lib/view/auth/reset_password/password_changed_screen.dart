import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

import '../../../utils/app_sizes.dart';

/// P15 · Password changed
class PasswordChangedScreen extends StatelessWidget {
  const PasswordChangedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = context.Appcolor;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppSizes.donePadding,
          child: Column(
            children: [
              // Green check circle
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(color: color.primary, shape: BoxShape.circle),
                child: Icon(Icons.check, size: 28, color: color.onPrimary),
              ),
              const SizedBox(height: 10),
              const AppText.display('Password changed', size: 26, textAlign: TextAlign.center),
              const SizedBox(height: 8),
              AppText.body(
                "Use your new password to log in. For safety, you've been logged out on other devices.",
                color: color.textSecondary,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),

              // Clears the reset screens so Back doesn't return to them.
              AppButton(
                title: 'Log in',
                onPressed: () => Navigator.pushNamedAndRemoveUntil(context, RoutesName.login_screen, (_) => false),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
