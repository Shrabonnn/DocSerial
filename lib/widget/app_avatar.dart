import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// Rounded square with initials. Sizes from the design: 42, 64, 88.
///
///   AppAvatar(initials: 'AR')
///   AppAvatar(initials: 'RA', size: 64)
class AppAvatar extends StatelessWidget {
  final String initials;
  final double size;
  final Color? backgroundColor;
  final Color? foregroundColor;

  const AppAvatar({super.key, required this.initials, this.size = 42, this.backgroundColor, this.foregroundColor});

  @override
  Widget build(BuildContext context) {
    final appColor = context.Appcolor;

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor ?? appColor.lightVersionOfPrimaryLightVersion,
        borderRadius: BorderRadius.circular(size * 0.32),
      ),
      child: AppText.body(
        initials,
        size: size * 0.32,
        fontWeight: FontWeight.w700,
        color: foregroundColor ?? appColor.primary,
      ),
    );
  }
}
