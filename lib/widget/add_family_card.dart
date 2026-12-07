import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// Dashed card with a + icon. "Add a family member", "Add another family member".
///
///   AddFamilyCard(title: 'Add a family member', subtitle: 'Book for your mother, father or child', onTap: () {})
class AddFamilyCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final IconData icon;

  const AddFamilyCard({
    super.key,
    required this.title,
    this.subtitle,
    this.onTap,
    this.icon = Icons.add,
  });

  @override
  Widget build(BuildContext context) {
    final appColor = context.Appcolor;
    final dashColor = context.isDark ? const Color(0xFF2F5247) : const Color(0xFFA9C2B9);

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque, // whole card is tappable
      child: CustomPaint(
        painter: _DashedBorder(color: dashColor),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Icon(icon, size: 20, color: appColor.primary),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText.body(title, color: appColor.primary, fontWeight: FontWeight.w600),
                    if (subtitle != null) AppText.small(subtitle!),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Draws a dashed rounded border around the card.
class _DashedBorder extends CustomPainter {
  _DashedBorder({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(14)));

    const dash = 6.0, gap = 4.0;
    for (final metric in path.computeMetrics()) {
      for (double d = 0; d < metric.length; d += dash + gap) {
        canvas.drawPath(metric.extractPath(d, d + dash), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorder old) => old.color != color;
}
