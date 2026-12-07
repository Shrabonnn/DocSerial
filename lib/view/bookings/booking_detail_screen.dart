import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/view/bookings/cancel_booking_sheet.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/info_banner.dart';
import 'package:doctor_queue/widget/key_value_card.dart';
import 'package:flutter/material.dart';

// ── Sample data (replace with API data) ──
const _booking = (
doctor: 'Dr. Arif Rahman',
serial: '07',
session: 'Tue 1 Dec · 5:00–9:00 PM',
patient: 'Rafiq Ahmed',
room: '304, 3rd floor',
fee: '৳800 · Unpaid',
changeUntil: 'Tue 3:00 PM',
);

/// P26 · Booking detail. Reschedule / Cancel show until 2 hours before start.
class BookingDetailScreen extends StatelessWidget {
  const BookingDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(title: _booking.doctor),
            Expanded(
              child: ListView(
                padding: AppSizes.pagePadding,
                children: [
                  KeyValueCard(
                    rows: [
                      KeyValueRow(label: 'Serial', value: _booking.serial, bigValue: true),
                      KeyValueRow(label: 'Session', value: _booking.session),
                      KeyValueRow(label: 'Patient', value: _booking.patient),
                      KeyValueRow(label: 'Room', value: _booking.room),
                      KeyValueRow(label: 'Fee', value: _booking.fee),
                    ],
                  ),
                  const SizedBox(height: 12),

                  InfoBanner(
                    icon: Icons.schedule,
                    text: 'Changes allowed until ${_booking.changeUntil}.',
                    backgroundColor: c.warningBackground,
                    foregroundColor: c.warningText,
                    borderColor: Colors.transparent,
                  ),
                  const SizedBox(height: 12),

                  AppButton(
                    title: 'Reschedule',
                    backgroundColor: c.lightVersionOfPrimaryLightVersion,
                    foregroundColor: c.primary,
                    onPressed: () => Navigator.pushNamed(context, RoutesName.reschedule_screen),
                  ),
                  const SizedBox(height: 12),
                  AppButton(
                    title: 'Cancel booking',
                    backgroundColor: c.errorBackground,
                    foregroundColor: c.error,
                    onPressed: () => showCancelBookingSheet(context, serial: _booking.serial),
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