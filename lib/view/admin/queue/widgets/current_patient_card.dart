import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// A03 · dark card: the patient inside the room.
class InConsultCard extends StatelessWidget {
  const InConsultCard({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: context.isDark ? c.cardBackground : c.textPrimary,
        borderRadius: BorderRadius.circular(18),
        border: context.isDark ? Border.all(color: c.line) : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppText.small('In consultation · 6 min', color: Colors.white70),
          const SizedBox(height: 4),
          _PatientRow(
            serial: '07',
            name: 'Rafiq Ahmed',
            info: 'App · ৳800 unpaid',
            serialColor: c.amber,
            textColor: Colors.white,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: AppButton(title: 'Mark done', height: 40, fontSize: 13, onPressed: () {})),
              const SizedBox(width: 8),
              Expanded(
                child: AppButton(
                  title: 'Mark paid',
                  height: 40,
                  fontSize: 13,
                  backgroundColor: const Color(0xFF2C4741),
                  foregroundColor: Colors.white,
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A04 · amber card: patient called, waiting for "I'm here".
class CallingCard extends StatelessWidget {
  const CallingCard({super.key, required this.onAction});

  final VoidCallback onAction; // any of the three buttons

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: c.warningBackground, borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText.small('Called · waiting for confirmation', color: c.warningText),
          const SizedBox(height: 4),
          _PatientRow(
            serial: '08',
            name: 'Shirin Akter',
            info: 'App booking',
            serialColor: c.warningText,
            textColor: c.warningText,
          ),
          const SizedBox(height: 12),

          // Time left
          LinearProgressIndicator(
            value: 0.62,
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
            color: c.amber,
            backgroundColor: c.warningText.withValues(alpha: 0.15),
          ),
          const SizedBox(height: 8),
          AppText.small('1:52 left · auto-calls #9 and moves #8 to the end', color: c.warningText),
          const SizedBox(height: 12),

          AppButton(title: 'Mark present', height: 40, fontSize: 13, onPressed: onAction),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  title: 'Skip now',
                  height: 40,
                  fontSize: 13,
                  backgroundColor: c.lightVersionOfPrimaryLightVersion,
                  foregroundColor: c.primary,
                  onPressed: onAction,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: AppButton(
                  title: 'No-show',
                  height: 40,
                  fontSize: 13,
                  backgroundColor: c.errorBackground,
                  foregroundColor: c.error,
                  onPressed: onAction,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          AppText.small("Walk-ins don't get the countdown; mark them present yourself.", color: c.warningText),
        ],
      ),
    );
  }
}

/// Big serial + name + one info line.
class _PatientRow extends StatelessWidget {
  const _PatientRow({
    required this.serial,
    required this.name,
    required this.info,
    required this.serialColor,
    required this.textColor,
  });

  final String serial, name, info;
  final Color serialColor, textColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AppText.serial(serial, color: serialColor),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.body(name, fontWeight: FontWeight.w600, color: textColor, maxLines: 1),
              AppText.label(info, fontWeight: FontWeight.w400, color: textColor, maxLines: 1),
            ],
          ),
        ),
      ],
    );
  }
}