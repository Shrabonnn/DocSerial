import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:flutter/material.dart';

/// Icon in a small bordered box (36×36): add, edit, settings.
///
///   AppIconBox(icon: Icons.add, onTap: () {})
class AppIconBox extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const AppIconBox({super.key, required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: c.cardBackground,
          border: Border.all(color: c.line),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 18, color: c.textPrimary),
      ),
    );
  }
}