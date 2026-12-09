import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_avatar.dart';
import 'package:doctor_queue/widget/app_badge.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/doctor_tile.dart';
import 'package:doctor_queue/widget/section_header.dart';
import 'package:flutter/material.dart';

// ── Sample data (replace with API data) ──
enum _Status { running, notArrived, later }

const _sessions = [
  (initials: 'NJ', doctor: 'Dr. Nusrat Jahan', dept: 'Cardiology', info: '4:00–8:00 PM · 22/30', badge: 'Running · #7', status: _Status.running),
  (initials: 'AR', doctor: 'Dr. Arif Rahman', dept: 'Medicine', info: '4:00–8:00 PM · 19/30', badge: 'Running · #8', status: _Status.running),
  (initials: 'TH', doctor: 'Dr. Tanvir Hasan', dept: 'Child Health', info: '4:00–7:00 PM · 26/30', badge: 'Running · #3', status: _Status.running),
  (initials: 'FA', doctor: 'Dr. Farhana Akter', dept: 'Gynae & Obstetrics', info: '4:00–7:00 PM · 18/30', badge: 'Not arrived', status: _Status.notArrived),
  (initials: 'SS', doctor: 'Dr. Sharmin Sultana', dept: 'Skin & VD', info: '7:30–10:00 PM · 10/30', badge: 'Later', status: _Status.later),
];

/// A01 · Today — admin home.
class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key, required this.onOpenLiveNow});

  final VoidCallback onOpenLiveNow; // goes to the Queue tab

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          AppTopBar(
            title: 'Today · Mon 30 Nov',
            showBack: false,
            action: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Bell in a small box
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: c.cardBackground,
                    border: Border.all(color: c.line),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.notifications_none, size: 20, color: c.textPrimary),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, RoutesName.admin_profile_screen),
                  child: const AppAvatar(initials: 'SI', size: 36),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 8, AppSizes.screenPadding, AppSizes.navBarSpace),
              children: [
                const Row(
                  children: [
                    Expanded(child: _StatCard(value: '85', label: 'Booked today')),
                    SizedBox(width: 8),
                    Expanded(child: _StatCard(value: '41', label: 'Seen')),
                  ],
                ),
                const SizedBox(height: 8),
                const Row(
                  children: [
                    Expanded(child: _StatCard(value: '9', label: 'Walk-ins')),
                    SizedBox(width: 8),
                    Expanded(child: _StatCard(value: '3', label: 'No-shows')),
                  ],
                ),
                const SizedBox(height: 12),
                AppButton(title: 'Open Live now (4 running)', onPressed: onOpenLiveNow),

                const SectionHeader(title: 'Sessions'),
                for (final s in _sessions)
                  DoctorTile(
                    initials: s.initials,
                    name: s.doctor,
                    subtitle: s.dept,
                    meta: s.info,
                    trailing: switch (s.status) {
                      _Status.running => AppBadge(text: s.badge, backgroundColor: c.amber, foregroundColor: const Color(0xFF3A2800)),
                      _Status.notArrived => AppBadge(text: s.badge, backgroundColor: c.warningBackground, foregroundColor: c.warningText),
                      _Status.later => AppBadge(text: s.badge, backgroundColor: c.line, foregroundColor: c.textSecondary),
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Big number with a small label.
class _StatCard extends StatelessWidget {
  const _StatCard({required this.value, required this.label});

  final String value, label;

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