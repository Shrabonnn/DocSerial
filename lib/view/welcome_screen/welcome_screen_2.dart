import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/view/welcome_screen/welcome_layout.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// P03 · Welcome 2 — watch the queue from anywhere.
class WelcomeScreen2 extends StatelessWidget {
  const WelcomeScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return WelcomeLayout(
      index: 1,
      art: const _SerialSlipArt(),
      title: 'Watch the queue from anywhere',
      body: 'See which serial the doctor is on and how many patients are ahead of you.',
      onNext: () => Navigator.pushNamed(context, RoutesName.welcome_screen_3),
      onSkip: () => Navigator.pushNamed(context, RoutesName.welcome_screen_3),
      buttons: [
        AppButton(
          title: 'Next',
          onPressed: () => Navigator.pushNamed(context, RoutesName.welcome_screen_3),
        ),
      ],
    );
  }
}

// ───────────── Art ─────────────

/// The serial slip: green stub with the number, dashed tear line, details.
class _SerialSlipArt extends StatelessWidget {
  const _SerialSlipArt();

  @override
  Widget build(BuildContext context) {
    final color = context.Appcolor;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: color.cardBackground,
        border: Border.all(color: color.line),
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Stub
            Container(
              constraints: const BoxConstraints(minWidth: 96),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              color: color.primary,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.small('Serial', color: color.onPrimary.withValues(alpha: 0.8)),
                  AppText.serial('19', color: color.onPrimary),
                ],
              ),
            ),

            // Tear line
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: SizedBox(width: 2, child: CustomPaint(painter: _DashedLine(color.line))),
            ),

            // Details
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppText.body('Dr. Arif Rahman', fontWeight: FontWeight.w600, maxLines: 1),
                    AppText.label('Medicine', fontWeight: FontWeight.w400),
                    AppText.small('Mon · 5:00–9:00 PM'),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const _LiveDot(),
                        const SizedBox(width: 6),
                        Flexible(
                          child: AppText.small(
                            'Now serving #7 · 12 ahead',
                            color: color.primary,
                            fontWeight: FontWeight.w600,
                            maxLines: 1,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Amber dot with a soft ring — means "live".
class _LiveDot extends StatelessWidget {
  const _LiveDot();

  @override
  Widget build(BuildContext context) {
    final amber = context.Appcolor.amber;

    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: amber,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: amber.withValues(alpha: 0.25), spreadRadius: 3)],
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
      ..strokeWidth = size.width;
    const dash = 5.0, gap = 4.0;
    for (double y = 0; y < size.height; y += dash + gap) {
      canvas.drawLine(Offset(size.width / 2, y), Offset(size.width / 2, y + dash), paint);
    }
  }

  @override
  bool shouldRepaint(_DashedLine old) => old.color != color;
}