import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_icon_box.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/empty_state.dart';
import 'package:doctor_queue/widget/info_banner.dart';
import 'package:doctor_queue/widget/section_header.dart';
import 'package:flutter/material.dart';

// ── Sample data (replace with API data) ──
const _noSessionsDoctor = 'Dr. Kamrul Islam'; // opens A22

// time: null = no session that day
const _days = [
  (day: 'Sun', time: '5:00–9:00 PM', cap: 'Cap 30 serials'),
  (day: 'Mon', time: '5:00–9:00 PM', cap: 'Cap 30 serials'),
  (day: 'Tue', time: '5:00–9:00 PM', cap: 'Cap 30 serials'),
  (day: 'Wed', time: null, cap: ''),
  (day: 'Thu', time: '5:00–9:00 PM', cap: 'Cap 30 serials'),
  (day: 'Fri', time: null, cap: ''),
  (day: 'Sat', time: '10:00 AM–1:00 PM', cap: 'Cap 20 serials'),
];

/// A10 · Weekly schedule
/// A22 · Empty: new doctor with no sessions yet
///
/// Doctor name comes from the route: pushNamed(RoutesName.weekly_schedule_screen, arguments: 'Dr. Arif Rahman')
class WeeklyScheduleScreen extends StatelessWidget {
  const WeeklyScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;
    final doctor = ModalRoute.of(context)?.settings.arguments as String? ?? 'Dr. Arif Rahman';
    final isEmpty = doctor == _noSessionsDoctor;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(title: 'Schedule · $doctor'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 4, AppSizes.screenPadding, 24),
                children: isEmpty ? _emptyContent(context) : [
                  for (final d in _days)
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: c.line))),
                      // Days without a session are faded
                      child: Opacity(
                        opacity: d.time == null ? 0.55 : 1,
                        child: Row(
                          children: [
                            SizedBox(width: 52, child: AppText.title(d.day, size: 15)),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText.body(d.time ?? 'No session', fontWeight: FontWeight.w600),
                                  AppText.small(d.time == null ? 'Tap to add' : d.cap),
                                ],
                              ),
                            ),
                            AppIconBox(icon: d.time == null ? Icons.add : Icons.edit_outlined, onTap: () {}),
                          ],
                        ),
                      ),
                    ),

                  const SectionHeader(title: 'Overrides'),
                  Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: c.lightVersionOfPrimaryLightVersion,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(Icons.calendar_today_outlined, size: 18, color: c.primary),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText.body('On leave 10–12 Dec', fontWeight: FontWeight.w600),
                            AppText.small('3 sessions cancelled, 41 patients notified'),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  AppButton(
                    title: 'Add leave or one-off change',
                    backgroundColor: c.lightVersionOfPrimaryLightVersion,
                    foregroundColor: c.primary,
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // A22
  List<Widget> _emptyContent(BuildContext context) {
    final c = context.Appcolor;

    return [
      InfoBanner(
        icon: Icons.visibility_off_outlined,
        title: "Patients can't see this doctor yet",
        text: 'Add at least one weekly session to open bookings.',
        backgroundColor: c.warningBackground,
        foregroundColor: c.warningText,
        borderColor: Colors.transparent,
      ),
      EmptyState(
        icon: Icons.calendar_today_outlined,
        title: 'No sessions yet',
        text: 'Add the days and times this doctor sits, and how many serials each session takes.',
        buttonText: 'Add weekly session',
        onPressed: () {}, // TODO: no design yet
      ),
    ];
  }
}