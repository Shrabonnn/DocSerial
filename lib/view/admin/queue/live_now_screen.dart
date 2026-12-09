import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/view/admin/queue/widgets/live_session_card.dart';
import 'package:doctor_queue/widget/app_chip.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/empty_state.dart';
import 'package:flutter/material.dart';

// ── Sample data (replace with API data) ──
const _nothingRunning = false; // true = A23

const _filters = ['Running (4)', 'Needs action (2)', 'All today'];

const _queues = [
  (initials: 'NJ', doctor: 'Dr. Nusrat Jahan', info: 'Cardiology · Room 210', now: '07', waiting: '12', avg: '11m', status: 'In consult · #7 · 9 min', button1: 'Done', button2: 'Call next', needsAction: false),
  (initials: 'AR', doctor: 'Dr. Arif Rahman', info: 'Medicine · Room 304', now: '08', waiting: '9', avg: '8m', status: 'Called #08 · 1:52 left to confirm', button1: 'Present', button2: 'Skip', needsAction: true),
  (initials: 'TH', doctor: 'Dr. Tanvir Hasan', info: 'Child Health · Room 118', now: '03', waiting: '21', avg: '7m', status: 'In consult · #3 · 2 min', button1: 'Done', button2: 'Call next', needsAction: false),
  (initials: 'FA', doctor: 'Dr. Farhana Akter', info: 'Gynae & Obstetrics · Room 402', now: '--', waiting: '18', avg: '9m', status: 'Doctor not arrived · due 4:00 PM', button1: 'Doctor arrived', button2: 'Delay', needsAction: true),
];

/// A02 · Live now — one card per running session.
/// A23 · Nothing running yet.
class LiveNowScreen extends StatefulWidget {
  const LiveNowScreen({super.key, required this.onSeeToday});

  final VoidCallback onSeeToday; // goes to the Today tab

  @override
  State<LiveNowScreen> createState() => _LiveNowScreenState();
}

class _LiveNowScreenState extends State<LiveNowScreen> {
  int _filter = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          const AppTopBar(title: _nothingRunning ? 'Live now' : 'Live now · 4:20 PM', showBack: false),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 8, AppSizes.screenPadding, AppSizes.navBarSpace),
              children: _nothingRunning ? [_empty()] : [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (int i = 0; i < _filters.length; i++)
                      AppChip(title: _filters[i], isSelected: _filter == i, onTap: () => setState(() => _filter = i)),
                  ],
                ),
                for (final q in _queues)
                  if (_filter != 1 || q.needsAction)
                    LiveSessionCard(
                      initials: q.initials,
                      doctor: q.doctor,
                      info: q.info,
                      now: q.now,
                      waiting: q.waiting,
                      avg: q.avg,
                      status: q.status,
                      button1: q.button1,
                      button2: q.button2,
                      needsAction: q.needsAction,
                      onTap: () => Navigator.pushNamed(context, RoutesName.queue_control_screen),
                    ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // A23
  Widget _empty() {
    return EmptyState(
      icon: Icons.format_list_bulleted,
      title: 'No sessions running',
      text: 'The first session today is Dr. Nusrat Jahan at 4:00 PM. Queues appear here when a doctor arrives.',
      buttonText: 'See today’s sessions',
      onPressed: widget.onSeeToday,
    );
  }
}