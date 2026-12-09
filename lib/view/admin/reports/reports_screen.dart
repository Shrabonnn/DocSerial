import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_badge.dart';
import 'package:doctor_queue/widget/app_chip.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/doctor_tile.dart';
import 'package:doctor_queue/widget/section_header.dart';
import 'package:doctor_queue/widget/stat_card.dart';
import 'package:flutter/material.dart';

// ── Sample data (replace with API data) ──
const _ranges = ['7 days', '30 days', 'Custom'];

const _perDay = [
  (day: 'Tue', count: 76),
  (day: 'Wed', count: 86),
  (day: 'Thu', count: 67),
  (day: 'Fri', count: 24),
  (day: 'Sat', count: 59),
  (day: 'Sun', count: 107),
  (day: 'Mon', count: 93),
];

const _consultTimes = [
  (initials: 'NJ', name: 'Dr. Nusrat Jahan', dept: 'Cardiology', avg: '11 min'),
  (initials: 'AR', name: 'Dr. Arif Rahman', dept: 'Medicine', avg: '8 min'),
  (initials: 'TH', name: 'Dr. Tanvir Hasan', dept: 'Child Health', avg: '7 min'),
];

/// A11 · Reports
class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  int _range = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          const AppTopBar(title: 'Reports', showBack: false),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 8, AppSizes.screenPadding, AppSizes.navBarSpace),
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (int i = 0; i < _ranges.length; i++)
                      AppChip(title: _ranges[i], isSelected: _range == i, onTap: () => setState(() => _range = i)),
                  ],
                ),
                const SizedBox(height: 12),

                const Row(
                  children: [
                    Expanded(child: StatCard(value: '512', label: 'Bookings')),
                    SizedBox(width: 8),
                    Expanded(child: StatCard(value: '6.1%', label: 'No-show rate')),
                  ],
                ),
                const SizedBox(height: 8),
                const Row(
                  children: [
                    Expanded(child: StatCard(value: '4.3%', label: 'Cancelled')),
                    SizedBox(width: 8),
                    Expanded(child: StatCard(value: '18%', label: 'Walk-ins')),
                  ],
                ),

                const SectionHeader(title: 'Bookings per day'),
                const _BarChart(),

                const SectionHeader(title: 'Average consult time'),
                for (final d in _consultTimes)
                  DoctorTile(
                    initials: d.initials,
                    name: d.name,
                    subtitle: d.dept,
                    meta: 'Last 7 days',
                    trailing: AppBadge(text: d.avg),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// One green bar per day, number on top, day below.
class _BarChart extends StatelessWidget {
  const _BarChart();

  static const double _maxBarHeight = 100;

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;
    final highest = _perDay.map((d) => d.count).reduce((a, b) => a > b ? a : b);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: c.cardBackground,
        border: Border.all(color: c.line),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (final d in _perDay)
            Expanded(
              child: Column(
                children: [
                  AppText.caption('${d.count}', color: c.textPrimary),
                  const SizedBox(height: 4),
                  Container(
                    height: _maxBarHeight * d.count / highest,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: c.primary,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(6), bottom: Radius.circular(2)),
                    ),
                  ),
                  const SizedBox(height: 4),
                  AppText.caption(d.day),
                ],
              ),
            ),
        ],
      ),
    );
  }
}