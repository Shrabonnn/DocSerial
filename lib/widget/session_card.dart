import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// One session box: day, date, time and how full it is.
/// Selected = green border + mint fill. Full = faded and can't be tapped.
///
///   SessionCard(day: 'Tomorrow', date: 'Tue 1', time: '5:00–9:00 PM', booked: 6, capacity: 30,
///               isSelected: true, onTap: () {})
class SessionCard extends StatelessWidget {
  final String day;
  final String date;
  final String time;
  final int booked;
  final int capacity;
  final bool isSelected;
  final VoidCallback? onTap;

  const SessionCard({
    super.key,
    required this.day,
    required this.date,
    required this.time,
    required this.booked,
    required this.capacity,
    this.isSelected = false,
    this.onTap,
  });

  bool get isFull => booked >= capacity;

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Opacity(
      opacity: isFull ? 0.5 : 1,
      child: GestureDetector(
        onTap: isFull ? null : onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? c.lightVersionOfPrimaryLightVersion : c.cardBackground,
            border: Border.all(color: isSelected ? c.primary : c.line, width: 1.5),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.body(day, fontWeight: FontWeight.w600),
              AppText.small(date),
              const SizedBox(height: 4),
              AppText.small(time, color: c.textPrimary),
              AppText.small(
                isFull ? 'Full' : '$booked/$capacity booked',
                color: isFull ? c.error : c.primary,
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
        ),
      ),
    );
  }
}