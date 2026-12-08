import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// Mint icon tile + title + one line of help + up to two buttons.
///
///   EmptyState(icon: Icons.search, title: 'No doctors match "dentist"',
///              text: 'Try a name or a department.', buttonText: 'Browse departments', onPressed: () {})
///
///   // Two buttons
///   EmptyState(..., buttonText: 'See other departments', onPressed: () {},
///              secondaryButtonText: 'Call front desk', onSecondaryPressed: () {})
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;
  final String? buttonText;
  final VoidCallback? onPressed;
  final String? secondaryButtonText; // outlined button under the main one
  final VoidCallback? onSecondaryPressed;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.text,
    this.buttonText,
    this.onPressed,
    this.secondaryButtonText,
    this.onSecondaryPressed,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 28, 8, 8),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: c.lightVersionOfPrimaryLightVersion,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(icon, size: 28, color: c.primary),
          ),
          const SizedBox(height: 12),
          AppText.title(title, textAlign: TextAlign.center),
          const SizedBox(height: 6),
          AppText.body(text, color: c.textSecondary, textAlign: TextAlign.center),
          if (buttonText != null) ...[
            const SizedBox(height: 12),
            AppButton(title: buttonText!, onPressed: onPressed),
          ],
          if (secondaryButtonText != null) ...[
            const SizedBox(height: 12),
            AppButton(
              title: secondaryButtonText!,
              onPressed: onSecondaryPressed,
              backgroundColor: Colors.transparent,
              foregroundColor: c.primary,
              borderColor: c.line,
            ),
          ],
        ],
      ),
    );
  }
}