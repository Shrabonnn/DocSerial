import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_avatar.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// One doctor's queue on Live now: numbers, status line, two buttons.
class LiveSessionCard extends StatelessWidget {
  final String initials, doctor, info;
  final String now, waiting, avg; // the three numbers
  final String status;
  final String button1, button2;
  final bool needsAction; // amber border
  final VoidCallback onTap;

  const LiveSessionCard({
    super.key,
    required this.initials,
    required this.doctor,
    required this.info,
    required this.now,
    required this.waiting,
    required this.avg,
    required this.status,
    required this.button1,
    required this.button2,
    this.needsAction = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(top: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: c.cardBackground,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: needsAction ? c.amber : c.line, width: needsAction ? 2 : 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Doctor
            Row(
              children: [
                AppAvatar(initials: initials, size: 36),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText.body(doctor, fontWeight: FontWeight.w600, maxLines: 1),
                      AppText.small(info, maxLines: 1),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, size: 18, color: c.textSecondary),
              ],
            ),
            const SizedBox(height: 10),

            // Now / Waiting / Avg
            Row(
              children: [
                Expanded(child: _NumberBox(label: 'Now', value: now)),
                const SizedBox(width: 6),
                Expanded(child: _NumberBox(label: 'Waiting', value: waiting)),
                const SizedBox(width: 6),
                Expanded(child: _NumberBox(label: 'Avg', value: avg)),
              ],
            ),
            const SizedBox(height: 8),

            AppText.small(status, fontWeight: FontWeight.w600, color: needsAction ? c.warningText : c.textSecondary),
            const SizedBox(height: 8),

            // Buttons
            Row(
              children: [
                Expanded(child: AppButton(title: button1, height: 40, fontSize: 13, onPressed: () {})),
                const SizedBox(width: 8),
                Expanded(
                  child: AppButton(
                    title: button2,
                    height: 40,
                    fontSize: 13,
                    backgroundColor: c.lightVersionOfPrimaryLightVersion,
                    foregroundColor: c.primary,
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _NumberBox extends StatelessWidget {
  const _NumberBox({required this.label, required this.value});

  final String label, value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: context.Appcolor.screenBackground,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText.caption(label),
          const SizedBox(height: 2),
          AppText.serial(value, size: 24, maxLines: 1),
        ],
      ),
    );
  }
}