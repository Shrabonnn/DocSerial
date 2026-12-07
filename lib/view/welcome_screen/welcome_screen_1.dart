import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/view/welcome_screen/welcome_layout.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// P02 · Welcome 1 — find a doctor sitting today.
class WelcomeScreen1 extends StatelessWidget {
  const WelcomeScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return WelcomeLayout(
      index: 0,
      art: const _DoctorsCardArt(),
      title: 'Find a doctor sitting today',
      body: 'Browse by department and see which doctors have serials left before you leave home.',
      onNext: () => Navigator.pushNamed(context, RoutesName.welcome_screen_2),
      onSkip: () => Navigator.pushNamed(context, RoutesName.welcome_screen_3),
      buttons: [
        AppButton(
          title: 'Next',
          onPressed: () => Navigator.pushNamed(context, RoutesName.welcome_screen_2),
        ),
      ],
    );
  }
}

// ───────────── Art ─────────────

class _DoctorsCardArt extends StatelessWidget {
  const _DoctorsCardArt();

  @override
  Widget build(BuildContext context) {
    final color = context.Appcolor;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: color.cardBackground,
        border: Border.all(color: color.line),
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
      ),
      child: Column(
        children: [
          const _DoctorRow(initials: 'AR', name: 'Dr. Arif Rahman', dept: 'Medicine', time: 'Today 5:00 PM', left: '11 left'),
          Divider(height: 1, color: color.line),
          const _DoctorRow(initials: 'TH', name: 'Dr. Tanvir Hasan', dept: 'Child Health', time: 'Today 6:00 PM', left: '4 left'),
        ],
      ),
    );
  }
}

class _DoctorRow extends StatelessWidget {
  const _DoctorRow({
    required this.initials,
    required this.name,
    required this.dept,
    required this.time,
    required this.left,
  });

  final String initials, name, dept, time, left;

  @override
  Widget build(BuildContext context) {
    final color = context.Appcolor;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            width: AppSizes.avatar,
            height: AppSizes.avatar,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.lightVersionOfPrimaryLightVersion,
              borderRadius: BorderRadius.circular(14),
            ),
            child: AppText.body(initials, color: color.primary, fontWeight: FontWeight.w700),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.body(name, fontWeight: FontWeight.w600, maxLines: 1),
                AppText.label(dept, fontWeight: FontWeight.w400),
                AppText.small(time),
              ],
            ),
          ),
          _Badge(text: left),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final color = context.Appcolor;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.lightVersionOfPrimaryLightVersion,
        borderRadius: BorderRadius.circular(8),
      ),
      child: AppText.small(text, color: color.primary, fontWeight: FontWeight.w600),
    );
  }
}