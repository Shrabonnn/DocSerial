import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// Small empty message inside a section (not the whole page).
/// Dashed border, mint icon tile, title and one line.
///
///   EmptyInlineCard(icon: Icons.calendar_today_outlined,
///                   title: 'No more sessions today', subtitle: 'Tomorrow: 9 doctors from 10:00 AM')
class EmptyInlineCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;

  const EmptyInlineCard({super.key, required this.icon, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return CustomPaint(
      painter: _DashedBorder(color: c.line),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: c.cardBackground, borderRadius: BorderRadius.circular(14)),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: c.lightVersionOfPrimaryLightVersion,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 22, color: c.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.body(title, fontWeight: FontWeight.w600),
                  if (subtitle != null) AppText.small(subtitle!),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashedBorder extends CustomPainter {
  _DashedBorder({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;
    final path = Path()..addRRect(RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(14)));
    for (final m in path.computeMetrics()) {
      for (double d = 0; d < m.length; d += 9) {
        canvas.drawPath(m.extractPath(d, d + 5), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorder old) => old.color != color;
}