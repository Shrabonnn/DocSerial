import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// Pill button for choices (Mother, Father, Today, +30 min …).
/// Has default colors; every color can be changed.
///
///   AppChip(title: 'Mother', isSelected: relation == 'Mother', onTap: () => setState(() => relation = 'Mother'))
class AppChip extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? selectedBackgroundColor;
  final Color? selectedForegroundColor;

  const AppChip({
    super.key,
    required this.title,
    this.isSelected = false,
    this.onTap,
    this.backgroundColor,
    this.foregroundColor,
    this.selectedBackgroundColor,
    this.selectedForegroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final appColor = context.Appcolor;

    // Design: selected = dark ink in light mode, green in dark mode.
    final selectedBg = selectedBackgroundColor ?? (context.isDark ? appColor.primary : appColor.textPrimary);
    final selectedFg = selectedForegroundColor ?? (context.isDark ? appColor.onPrimary : appColor.cardBackground);

    final bg = isSelected ? selectedBg : (backgroundColor ?? appColor.cardBackground);
    final fg = isSelected ? selectedFg : (foregroundColor ?? appColor.textPrimary);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: isSelected ? selectedBg : appColor.line, width: 1.5),
        ),
        child: AppText.label(title, color: fg, fontWeight: FontWeight.w500),
      ),
    );
  }
}
