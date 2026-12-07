import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:flutter/material.dart';

/// Thin line between rows or sections.
///
///   const AppDivider()
///   const AppDivider(space: 32, indent: 54)   // more space around, starts after an avatar
class AppDivider extends StatelessWidget {
  final double space; // total height the divider takes (line is in the middle)
  final double thickness;
  final Color? color;
  final double indent; // empty space on the left
  final double endIndent; // empty space on the right

  const AppDivider({
    super.key,
    this.space = 1,
    this.thickness = 1,
    this.color,
    this.indent = 0,
    this.endIndent = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: space,
      thickness: thickness,
      color: color ?? context.Appcolor.line,
      indent: indent,
      endIndent: endIndent,
    );
  }
}
