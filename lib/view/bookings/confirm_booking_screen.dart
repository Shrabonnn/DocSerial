import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/view/bookings/session_full_sheet.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/info_banner.dart';
import 'package:doctor_queue/widget/key_value_card.dart';
import 'package:flutter/material.dart';

// ── Sample data (replace with API data) ──
// true = pretend someone took the last serial, to see P24.
const _sessionJustFilled = false;

/// P22 · Confirm booking — last check before booking.
class ConfirmBookingScreen extends StatefulWidget {
  const ConfirmBookingScreen({super.key});

  @override
  State<ConfirmBookingScreen> createState() => _ConfirmBookingScreenState();
}

class _ConfirmBookingScreenState extends State<ConfirmBookingScreen> {
  bool _loading = false;

  void _goToConfirmed() {
    // Remove the booking screens so Back from "confirmed" goes Home.
    Navigator.pushNamedAndRemoveUntil(
      context,
      RoutesName.booking_confirmed_screen,
      ModalRoute.withName(RoutesName.home_screen),
    );
  }

  Future<void> _confirm() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 800)); // TODO: call booking API
    if (!mounted) return;
    setState(() => _loading = false);

    if (_sessionJustFilled) {
      showSessionFullSheet(context, onBookOther: _goToConfirmed);
    } else {
      _goToConfirmed();
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Confirm booking'),
            Expanded(
              child: ListView(
                padding: AppSizes.pagePadding,
                children: [
                  const KeyValueCard(
                    rows: [
                      KeyValueRow(label: 'Doctor', value: 'Dr. Arif Rahman', note: 'Medicine · Room 304'),
                      KeyValueRow(label: 'Session', value: 'Tue 1 Dec · 5:00–9:00 PM'),
                      KeyValueRow(label: 'Patient', value: 'Rafiq Ahmed (Myself)'),
                      KeyValueRow(label: 'Fee', value: '৳800 · pay at hospital counter'),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Amber note = InfoBanner with warning colors
                  InfoBanner(
                    icon: Icons.schedule,
                    text: 'You can cancel or reschedule until 3:00 PM on Tuesday (2 hours before the session).',
                    backgroundColor: c.warningBackground,
                    foregroundColor: c.warningText,
                    borderColor: Colors.transparent,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 10, AppSizes.screenPadding, 12),
          child: AppButton(title: 'Confirm booking', isLoading: _loading, onPressed: _confirm),
        ),
      ),
    );
  }
}