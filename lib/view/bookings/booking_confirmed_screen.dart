import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

// ── Sample data (replace with API data) ──
const _booking = (
serial: '07',
doctor: 'Dr. Arif Rahman',
dept: 'Medicine',
session: 'Tue 1 Dec · 5:00–9:00 PM',
estimate: 'Estimated around 5:45–6:05 PM',
);

/// P23 · Booking confirmed — the serial number is the hero.
class BookingConfirmedScreen extends StatelessWidget {
  const BookingConfirmedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: AppSizes.donePadding,
          children: [
            // Green check circle
            Center(
              child: Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(color: c.primary, shape: BoxShape.circle),
                child: Icon(Icons.check, size: 28, color: c.onPrimary),
              ),
            ),
            const SizedBox(height: 10),
            const AppText.display('Booking confirmed', size: 26, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            AppText.body(
              "We'll remind you 1 hour before and when your turn is near.",
              color: c.textSecondary,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 18),

            const _BigSlip(),
            const SizedBox(height: 18),

            AppButton(
              title: 'Add to calendar',
              backgroundColor: c.lightVersionOfPrimaryLightVersion,
              foregroundColor: c.primary,
              onPressed: () {}, // TODO: add to device calendar
            ),
            const SizedBox(height: 12),
            AppButton(
              title: 'Go to my bookings',
              backgroundColor: Colors.transparent,
              foregroundColor: c.primary,
              borderColor: c.line,
              // arguments: 2 = open the Bookings tab
              onPressed: () => Navigator.pushNamedAndRemoveUntil(context, RoutesName.home_screen, (_) => false, arguments: 2),
            ),
          ],
        ),
      ),
    );
  }
}

/// Large vertical slip: green top with the serial, dashed tear line, details.
class _BigSlip extends StatelessWidget {
  const _BigSlip();

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: c.cardBackground,
        border: Border.all(color: c.line),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          // Top
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            color: c.primary,
            child: Column(
              children: [
                AppText.small('Serial', color: c.onPrimary.withValues(alpha: 0.8)),
                AppText.serial(_booking.serial, size: AppSizes.fit(context, 84), color: c.onPrimary),
              ],
            ),
          ),

          // Tear line
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: SizedBox(height: 2, child: CustomPaint(painter: _DashedLine(c.line), size: Size.infinite)),
          ),

          // Details
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                AppText.body(_booking.doctor, fontWeight: FontWeight.w600),
                AppText.label(_booking.dept, fontWeight: FontWeight.w400),
                AppText.small(_booking.session),
                const SizedBox(height: 8),
                AppText.small(_booking.estimate, color: c.primary, fontWeight: FontWeight.w600),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DashedLine extends CustomPainter {
  _DashedLine(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = size.height;
    for (double x = 0; x < size.width; x += 9) {
      canvas.drawLine(Offset(x, size.height / 2), Offset(x + 5, size.height / 2), paint);
    }
  }

  @override
  bool shouldRepaint(_DashedLine old) => old.color != color;
}