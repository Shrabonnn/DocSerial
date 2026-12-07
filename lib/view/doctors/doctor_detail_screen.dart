import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_avatar.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/section_header.dart';
import 'package:doctor_queue/widget/session_card.dart';
import 'package:flutter/material.dart';

import '../../routes/routes_name.dart';

// ── Sample data (replace with API data) ──
const _doctor = (
initials: 'AR',
name: 'Dr. Arif Rahman',
dept: 'Medicine',
degrees: 'MBBS, FCPS (Medicine)',
fee: '৳800',
experience: '12 yrs',
room: 'Room 304',
floor: '3rd floor',
);

const _sessions = [
  (day: 'Today', date: 'Mon 30', time: '5:00–9:00 PM', booked: 19, capacity: 30, shortDay: 'today'),
  (day: 'Tomorrow', date: 'Tue 1', time: '5:00–9:00 PM', booked: 6, capacity: 30, shortDay: 'Tuesday'),
  (day: 'Wed', date: 'Dec 2', time: '5:00–9:00 PM', booked: 30, capacity: 30, shortDay: 'Wednesday'),
  (day: 'Thu', date: 'Dec 3', time: '5:00–9:00 PM', booked: 2, capacity: 30, shortDay: 'Thursday'),
];

/// P20 · Doctor detail: profile, fee, and the next 7 days of sessions.
class DoctorDetailScreen extends StatefulWidget {
  const DoctorDetailScreen({super.key});

  @override
  State<DoctorDetailScreen> createState() => _DoctorDetailScreenState();
}

class _DoctorDetailScreenState extends State<DoctorDetailScreen> {
  int? _selected = 1; // index in _sessions; null = nothing picked

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;
    final picked = _selected == null ? null : _sessions[_selected!];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 0, AppSizes.screenPadding, 24),
                children: [
                  // Hero
                  Center(child: AppAvatar(initials: _doctor.initials, size: 88)),
                  const SizedBox(height: 12),
                  AppText.title(_doctor.name, size: 23, textAlign: TextAlign.center),
                  AppText.body(_doctor.dept, color: c.primary, fontWeight: FontWeight.w600, textAlign: TextAlign.center),
                  AppText.small(_doctor.degrees, textAlign: TextAlign.center),
                  const SizedBox(height: 14),

                  // Fee · experience · room
                  Row(
                    children: [
                      Expanded(child: _FactBox(value: _doctor.fee, label: 'Fee')),
                      const SizedBox(width: 8),
                      Expanded(child: _FactBox(value: _doctor.experience, label: 'Experience')),
                      const SizedBox(width: 8),
                      Expanded(child: _FactBox(value: _doctor.room, label: _doctor.floor)),
                    ],
                  ),

                  const SectionHeader(title: 'Sessions'),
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
                  const SizedBox(height: 10),
                  const AppText.small('You can book up to 7 days ahead. Pay the fee at the hospital counter.'),
                ],
              ),
            ),
          ],
        ),
      ),

      // Book button stays at the bottom while the page scrolls
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 10, AppSizes.screenPadding, 12),
          child: AppButton(
            title: picked == null ? 'Pick a session' : 'Book ${picked.shortDay} session',
            onPressed: picked == null ? null : () => Navigator.pushNamed(context, RoutesName.choose_patient_screen), // TODO: go to Choose patient (P21)
          ),
        ),
      ),
    );
  }
}

/// Small box with a bold value and a gray label.
class _FactBox extends StatelessWidget {
  const _FactBox({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: c.cardBackground,
        border: Border.all(color: c.line),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText.body(value, fontWeight: FontWeight.w600, maxLines: 1),
          AppText.caption(label, maxLines: 1),
        ],
      ),
    );
  }
}