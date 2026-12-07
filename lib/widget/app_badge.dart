import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// Small label like "11 left", "Booked", "Live", "Full".
/// Default = mint with green text; change colors for other states.
///
///   AppBadge(text: '11 left')
///   AppBadge(text: 'Full', backgroundColor: c.errorBackground, foregroundColor: c.error)
class AppBadge extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? foregroundColor;

  const AppBadge({super.key, required this.text, this.backgroundColor, this.foregroundColor});

  @override
  Widget build(BuildContext context) {
    final appColor = context.Appcolor;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor ?? appColor.lightVersionOfPrimaryLightVersion,
        borderRadius: BorderRadius.circular(8),
      ),
      child: AppText.small(text, color: foregroundColor ?? appColor.primary, fontWeight: FontWeight.w600),
    );
  }
}
