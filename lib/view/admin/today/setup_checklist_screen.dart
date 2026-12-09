import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_avatar.dart';
import 'package:doctor_queue/widget/app_badge.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:flutter/material.dart';

// ── Sample data (replace with API data) ──
const _doneSteps = 1; // how many steps are finished

const _steps = [
  (title: 'Add departments', info: 'Medicine, Cardiology, Child Health…'),
  (title: 'Add doctors', info: 'Name, department, fee'),
  (title: 'Set weekly schedules', info: 'Sessions open for booking 7 days ahead'),
  (title: 'Invite your staff', info: 'Optional · super admin only'),
];

/// A13 · Today, first run — shown until the hospital is set up.
class SetupChecklistScreen extends StatelessWidget {
  const SetupChecklistScreen({super.key, required this.onOpenManage});

  final VoidCallback onOpenManage; // goes to the Manage tab

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          AppTopBar(
            title: 'Welcome, Sadia',
            showBack: false,
            action: GestureDetector(
              onTap: () => Navigator.pushNamed(context, RoutesName.admin_profile_screen),
              child: const AppAvatar(initials: 'SI', size: 36),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 4, AppSizes.screenPadding, AppSizes.navBarSpace),
              children: [
                AppText.body(
                  'Set up Kashful General Hospital in 4 steps. Patients can book once a doctor has a schedule.',
                  color: c.textSecondary,
                ),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: _doneSteps / _steps.length,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                  color: c.primary,
                  backgroundColor: c.line,
                ),
                const SizedBox(height: 6),
                AppText.small('$_doneSteps of ${_steps.length} done'),
                const SizedBox(height: 8),

                for (int i = 0; i < _steps.length; i++)
                  _StepCard(
                    number: i + 1,
                    title: _steps[i].title,
                    info: _steps[i].info,
                    isDone: i < _doneSteps,
                    isCurrent: i == _doneSteps,
                    onTap: onOpenManage,
                  ),
                const SizedBox(height: 12),
                AppButton(
                  title: 'Add a doctor',
                  onPressed: () => Navigator.pushNamed(context, RoutesName.add_doctor_screen),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Done = green check, current = green border.
class _StepCard extends StatelessWidget {
  const _StepCard({
    required this.number,
    required this.title,
    required this.info,
    required this.isDone,
    required this.isCurrent,
    required this.onTap,
  });

  final int number;
  final String title, info;
  final bool isDone, isCurrent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(top: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: c.cardBackground,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: isCurrent ? c.primary : c.line, width: isCurrent ? 2 : 1),
        ),
        child: Row(
          children: [
            // Number or check
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDone ? c.primary : c.screenBackground,
                border: Border.all(color: isDone || isCurrent ? c.primary : c.line, width: 1.5),
              ),
              child: isDone
                  ? Icon(Icons.check, size: 14, color: c.onPrimary)
                  : AppText.label('$number', color: isCurrent ? c.primary : c.textPrimary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Finished steps are gray with a line through
                  DefaultTextStyle.merge(
                    style: TextStyle(
                      decoration: isDone ? TextDecoration.lineThrough : null,
                      decorationColor: c.textSecondary,
                    ),
                    child: AppText.body(
                      title,
                      fontWeight: FontWeight.w600,
                      color: isDone ? c.textSecondary : c.textPrimary,
                    ),
                  ),
                  AppText.small(info, maxLines: 1),
                ],
              ),
            ),
            const SizedBox(width: 8),
            if (isDone)
              const AppBadge(text: '3 added')
            else
              Icon(Icons.chevron_right, size: 18, color: c.textSecondary),
          ],
        ),
      ),
    );
  }
}