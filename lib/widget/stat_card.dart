import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// Big number with a small label.
///
///   StatCard(value: '512', label: 'Bookings')
class StatCard extends StatelessWidget {
  final String value;
  final String label;

  const StatCard({super.key, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: c.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: c.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText.title(value, size: 26, fontWeight: FontWeight.w700),
          AppText.small(label),
        ],
      ),
    );
  }
}