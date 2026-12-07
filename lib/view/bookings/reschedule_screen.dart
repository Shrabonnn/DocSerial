import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/info_banner.dart';
import 'package:doctor_queue/widget/section_header.dart';
import 'package:doctor_queue/widget/session_card.dart';
import 'package:flutter/material.dart';

import '../../widget/app_snackbar.dart';

// ── Sample data (replace with API data) ──
const _current = (day: 'Tuesday', label: 'Tue 1 Dec', serial: '07');

const _sessions = [
  (day: 'Wed', date: 'Dec 2', time: '5:00–9:00 PM', booked: 30, capacity: 30, fullDay: 'Wednesday'),
  (day: 'Thu', date: 'Dec 3', time: '5:00–9:00 PM', booked: 2, capacity: 30, fullDay: 'Thursday'),
  (day: 'Sat', date: 'Dec 5', time: '5:00–9:00 PM', booked: 0, capacity: 30, fullDay: 'Saturday'),
];

/// P27 · Reschedule — same doctor, other sessions. New serial is issued; old one is freed.
class RescheduleScreen extends StatefulWidget {
  const RescheduleScreen({super.key});

  @override
  State<RescheduleScreen> createState() => _RescheduleScreenState();
}

class _RescheduleScreenState extends State<RescheduleScreen> {
  int? _selected;
  bool _loading = false;

  Future<void> _move(String day) async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 800)); // TODO: call reschedule API
    if (!mounted) return;

    AppSnackBar.show(context, 'Moved to $day', type: SnackType.success);
    Navigator.pop(context); // back to Booking detail
  }

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;
    final picked = _selected == null ? null : _sessions[_selected!];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Reschedule'),
            Expanded(
              child: ListView(
                padding: AppSizes.pagePadding,
                children: [
                  // Current booking
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: c.cardBackground,
                      border: Border.all(color: c.line),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: AppText.label(
                      'Current: ${_current.label} · Serial #${_current.serial}',
                      fontWeight: FontWeight.w400,
                      color: c.textSecondary,
                    ),
                  ),

                  const SectionHeader(title: 'Pick a new session'),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childAspectRatio: 1.45,
                    padding: EdgeInsets.zero,
                    children: [
                      for (int i = 0; i < _sessions.length; i++)
                        SessionCard(
                          day: _sessions[i].day,
                          date: _sessions[i].date,
                          time: _sessions[i].time,
                          booked: _sessions[i].booked,
                          capacity: _sessions[i].capacity,
                          isSelected: _selected == i,
                          onTap: () => setState(() => _selected = i),
                        ),
                    ],
                  ),

                  // What will happen — shown after a session is picked
                  if (picked != null) ...[
                    const SizedBox(height: 12),
                    InfoBanner(
                      icon: Icons.confirmation_number_outlined,
                      text: "You'll get a new serial for ${picked.fullDay}. "
                          'Serial #${_current.serial} on ${_current.day} will be released.',
                      backgroundColor: c.warningBackground,
                      foregroundColor: c.warningText,
                      borderColor: Colors.transparent,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 10, AppSizes.screenPadding, 12),
          child: AppButton(
            title: picked == null ? 'Pick a session' : 'Move to ${picked.fullDay}',
            isLoading: _loading,
            onPressed: picked == null ? null : () => _move(picked.fullDay),
          ),
        ),
      ),
    );
  }
}