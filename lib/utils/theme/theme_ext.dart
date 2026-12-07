import 'package:doctor_queue/utils/theme/app_color.dart';
import 'package:flutter/material.dart';

extension ThemeExt on BuildContext {
  AppColor get Appcolor => Theme.of(this).extension<AppColor>() ?? DefaultColor();

  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}