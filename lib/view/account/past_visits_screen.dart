import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_snackbar.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/doctor_tile.dart';
import 'package:flutter/material.dart';

// ── Sample data (replace with API data) ──
const _phone = '01712-345678';
const _visits = [
  (initials: 'AR', doctor: 'Dr. Arif Rahman', dept: 'Medicine', info: '12 Oct · Walk-in · Done'),
  (initials: 'TH', doctor: 'Dr. Tanvir Hasan', dept: 'Child Health', info: '3 Sep · Walk-in · Done'),
];

/// P38 · Past visits found — shown once after sign-up when the phone matches
/// walk-in visits from the front desk. Linking is opt-in.
class PastVisitsScreen extends StatelessWidget {
  const PastVisitsScreen({super.key});

  void _goHome(BuildContext context) =>
      Navigator.pushNamedAndRemoveUntil(context, RoutesName.home_screen, (_) => false);

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'We found your visits', showBack: false),
            Expanded(
              child: ListView(
                padding: AppSizes.pagePadding,
                children: [
                  // Text with the phone number in bold
                  Text.rich(
                    TextSpan(
                      style: TextStyle(color: c.textSecondary, fontSize: 14, height: 1.45),
                      children: [
                        TextSpan(text: 'The front desk registered ${_visits.length} visits with '),
                        TextSpan(text: _phone, style: TextStyle(color: c.textPrimary, fontWeight: FontWeight.w600)),
                        const TextSpan(text: '. Add them to your account to see them in My bookings and book the same doctors again.'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),

                  for (final v in _visits)
                    DoctorTile(initials: v.initials, name: v.doctor, subtitle: v.dept, meta: v.info),

                  const SizedBox(height: 12),
                  AppButton(
                    title: 'Add to my account',
                    onPressed: () {
                      // TODO: link visits via API
                      AppSnackBar.show(context, '${_visits.length} visits added to My bookings', type: SnackType.success);
                      _goHome(context);
                    },
                  ),
                  const SizedBox(height: 12),
                  AppButton(
                    title: "These aren't mine",
                    backgroundColor: Colors.transparent,
                    foregroundColor: c.primary,
                    borderColor: c.line,
                    onPressed: () => _goHome(context), // TODO: tell API to ignore these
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