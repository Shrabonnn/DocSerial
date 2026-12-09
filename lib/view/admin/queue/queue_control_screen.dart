import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/view/admin/queue/add_walk_in_sheet.dart';
import 'package:doctor_queue/view/admin/queue/delay_session_sheet.dart';
import 'package:doctor_queue/view/admin/queue/patient_actions_sheet.dart';
import 'package:doctor_queue/view/admin/queue/widgets/current_patient_card.dart';
import 'package:doctor_queue/widget/app_badge.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_chip.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/section_header.dart';
import 'package:flutter/material.dart';

// ── Sample data (replace with API data) ──
const _doctors = ['Arif · Medicine', 'Nusrat · Cardio', 'Tanvir · Child  •', 'Farhana · Gynae']; // • = needs action

const _waiting = [
  (serial: '#8', name: 'Shirin Akter', info: 'App · Paid', warn: false),
  (serial: '#9', name: 'Mizanur Rahman', info: 'Walk-in · Unpaid', warn: true),
  (serial: '#10', name: 'Ayesha Begum', info: 'App · Unpaid', warn: false),
  (serial: '#11', name: 'Jahid Hasan', info: 'App · Paid', warn: false),
  (serial: '#4', name: 'Rumana Haque', info: 'Requeued · missed once', warn: true),
];

/// A03 · Queue control
/// A04 · Waiting for "I'm here" (after tapping Call next)
class QueueControlScreen extends StatefulWidget {
  const QueueControlScreen({super.key});

  @override
  State<QueueControlScreen> createState() => _QueueControlScreenState();
}

class _QueueControlScreenState extends State<QueueControlScreen> {
  int _doctor = 0;
  bool _isCalling = false; // false = A03, true = A04

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'Dr. Arif Rahman',
              action: AppBadge(text: 'Running', backgroundColor: c.warningBackground, foregroundColor: c.warningText),
            ),

            // Switch between running doctors
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.screenPadding),
              child: Row(
                children: [
                  for (int i = 0; i < _doctors.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: AppChip(
                        title: _doctors[i],
                        isSelected: _doctor == i,
                        onTap: () => setState(() => _doctor = i),
                      ),
                    ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 12, AppSizes.screenPadding, 24),
                children: [
                  const AppText.small('4:00–8:00 PM · 19/30 booked · avg 8 min'),
                  const SizedBox(height: 10),

                  if (_isCalling)
                    CallingCard(onAction: () => setState(() => _isCalling = false))
                  else ...[
                    const InConsultCard(),
                    const SizedBox(height: 12),
                    AppButton(title: 'Call next', onPressed: () => setState(() => _isCalling = true)),
                  ],
                  const SizedBox(height: 8),

                  Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          title: 'Walk-in',
                          icon: Icons.directions_walk,
                          height: 40,
                          fontSize: 13,
                          backgroundColor: c.lightVersionOfPrimaryLightVersion,
                          foregroundColor: c.primary,
                          onPressed: () => showAddWalkInSheet(context),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: AppButton(
                          title: 'Delay',
                          icon: Icons.schedule,
                          height: 40,
                          fontSize: 13,
                          backgroundColor: c.lightVersionOfPrimaryLightVersion,
                          foregroundColor: c.primary,
                          onPressed: () => showDelaySessionSheet(context),
                        ),
                      ),
                    ],
                  ),

                  SectionHeader(title: 'Waiting · 12', actionText: 'Done · 6', onAction: () {}),
                  for (final p in _waiting)
                    InkWell(
                      onTap: () => showPatientActionsSheet(context, serial: p.serial, name: p.name, info: p.info),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(border: Border(bottom: BorderSide(color: c.line))),
                        child: Row(
                          children: [
                            SizedBox(width: 46, child: AppText.title(p.serial, size: 18, fontWeight: FontWeight.w700)),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText.body(p.name, fontWeight: FontWeight.w600, maxLines: 1),
                                  AppText.small(p.info, color: p.warn ? c.warningText : c.textSecondary),
                                ],
                              ),
                            ),
                            Icon(Icons.chevron_right, size: 18, color: c.textSecondary),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}