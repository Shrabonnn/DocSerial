import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_badge.dart';
import 'package:doctor_queue/widget/app_segmented_tabs.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/doctor_tile.dart';
import 'package:doctor_queue/widget/empty_state.dart';
import 'package:flutter/material.dart';

import '../../routes/routes_name.dart';

enum _Status { live, booked, done, noShow }

// ── Sample data (replace with API data) ──
const _bookings = [
  (initials: 'AR', doctor: 'Dr. Arif Rahman', dept: 'Medicine', info: 'Today · Serial #19 · 5:00 PM', status: _Status.live),
  (initials: 'AR', doctor: 'Dr. Arif Rahman', dept: 'Medicine', info: 'Tue 1 Dec · Serial #07 · Rafiq', status: _Status.booked),
  (initials: 'FA', doctor: 'Dr. Farhana Akter', dept: 'Gynae & Obstetrics', info: 'Thu 3 Dec · Serial #03 · Ayesha (Mother)', status: _Status.booked),
  (initials: 'TH', doctor: 'Dr. Tanvir Hasan', dept: 'Child Health', info: '12 Nov · Raiyan (Son) · Done', status: _Status.done),
  (initials: 'SS', doctor: 'Dr. Sharmin Sultana', dept: 'Skin & VD', info: '2 Nov · Rafiq · Missed', status: _Status.noShow),
];

/// P25 · My bookings  (P44 = empty)
class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  int _tab = 0; // 0 = Upcoming, 1 = Past

  @override
  Widget build(BuildContext context) {
    bool upcoming(_Status s) => s == _Status.live || s == _Status.booked;
    final list = _bookings.where((b) => _tab == 0 ? upcoming(b.status) : !upcoming(b.status)).toList();

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          const AppTopBar(title: 'My bookings', showBack: false),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 4, AppSizes.screenPadding, AppSizes.navBarSpace),
              children: [
                AppSegmentedTabs(
                  tabs: const ['Upcoming', 'Past'],
                  currentIndex: _tab,
                  onChanged: (i) => setState(() => _tab = i),
                ),
                const SizedBox(height: 4),

                if (list.isEmpty)
                  EmptyState(
                    icon: Icons.confirmation_number_outlined,
                    title: _tab == 0 ? 'No bookings yet' : 'No past visits',
                    text: 'Find a doctor and book a serial. You can book for family members too.',
                  )
                else
                  for (final b in list)
                    DoctorTile(
                      initials: b.initials,
                      name: b.doctor,
                      subtitle: b.dept,
                      meta: b.info,
                      trailing: _StatusBadge(status: b.status),
                      onTap: switch (b.status) {
                        _Status.live => () => Navigator.pushNamed(context, RoutesName.live_queue_screen),
                        _Status.booked => () => Navigator.pushNamed(context, RoutesName.booking_detail_screen),
                        _Status.done => () => Navigator.pushNamed(context, RoutesName.doctor_detail_screen), // Book again
                        _Status.noShow => null,
                      }, // TODO: Live → Live queue // TODO: open Booking detail / Live queue
                    ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Badge color by booking status.
class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});

  final _Status status;

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    switch (status) {
      case _Status.live:
        return AppBadge(text: 'Live', backgroundColor: c.amber, foregroundColor: const Color(0xFF3A2800));
      case _Status.booked:
        return const AppBadge(text: 'Booked');
      case _Status.done:
        return AppBadge(text: 'Book again', backgroundColor: Colors.transparent, foregroundColor: c.primary);
      case _Status.noShow:
        return AppBadge(text: 'No-show', backgroundColor: c.errorBackground, foregroundColor: c.error);
    }
  }
}
