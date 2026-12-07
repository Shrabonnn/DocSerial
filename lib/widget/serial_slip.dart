import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// The app's signature card: green stub with the serial, dashed tear line, details.
///
///   SerialSlip(serial: '19', title: 'Dr. Arif Rahman', subtitle: 'Medicine',
///              meta: 'Today · 5:00–9:00 PM', liveText: 'Now serving #7 · 12 ahead')
class SerialSlip extends StatelessWidget {
  final String serial;
  final String title;
  final String? subtitle;
  final String? meta;
  final String? liveText; // green line with an amber dot
  final VoidCallback? onTap;

  const SerialSlip({
    super.key,
    required this.serial,
    required this.title,
    this.subtitle,
    this.meta,
    this.liveText,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: c.cardBackground,
          border: Border.all(color: c.line),
          borderRadius: BorderRadius.circular(16),
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Stub
              Container(
                constraints: const BoxConstraints(minWidth: 96),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                color: c.primary,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText.small('Serial', color: c.onPrimary.withValues(alpha: 0.8)),
                    AppText.serial(serial, color: c.onPrimary),
                  ],
                ),
              ),

              // Tear line
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: SizedBox(width: 2, child: CustomPaint(painter: _DashedLine(c.line))),
              ),

              // Details
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppText.body(title, fontWeight: FontWeight.w600, maxLines: 1),
                      if (subtitle != null) AppText.label(subtitle!, fontWeight: FontWeight.w400),
                      if (meta != null) AppText.small(meta!),
                      if (liveText != null) ...[
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: c.amber,
                                shape: BoxShape.circle,
                                boxShadow: [BoxShadow(color: c.amber.withValues(alpha: 0.25), spreadRadius: 3)],
                              ),
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: AppText.small(liveText!, color: c.primary, fontWeight: FontWeight.w600, maxLines: 1),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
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
    for (double y = 0; y < size.height; y += 9) {
      canvas.drawLine(Offset(size.width / 2, y), Offset(size.width / 2, y + 5), paint);
    }
  }

  @override
  bool shouldRepaint(_DashedLine old) => old.color != color;
}
