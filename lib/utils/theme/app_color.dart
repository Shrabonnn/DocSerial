import 'package:flutter/material.dart';

class AppColor extends ThemeExtension<AppColor> {
  AppColor({
    required this.primary,
    required this.secondary,
    required this.screenBackground,
    required this.primaryLightVersion,
    required this.cardBackground,
    required this.lightVersionOfPrimaryLightVersion,
    required this.textPrimary,
    required this.textSecondary,
    required this.textAppbar,
    required this.active,
    required this.glassBackground,
    required this.onPrimary,
    required this.line,
    required this.amber,
    required this.error,
    required this.errorBackground,
    required this.warningBackground,
    required this.warningText,
    required this.placeholder,
  });

  /// accent — "ward green". Buttons, links, slip stub, active nav icon.
  final Color primary;

  /// muted — secondary text tone (meta, hints, inactive nav).
  final Color secondary;

  /// bg — page background.
  final Color screenBackground;

  /// Soft green: queue "done" dots, light progress.
  final Color primaryLightVersion;

  /// surface — cards, sheets, inputs, bottom nav.
  final Color cardBackground;

  /// accent-2 — "mint wash". Icon tiles, avatars, secondary buttons,
  /// selected session, active nav pill.
  final Color lightVersionOfPrimaryLightVersion;

  /// ink — titles, names, values.
  final Color textPrimary;

  /// muted — subtitles, meta, labels on key–value rows.
  final Color textSecondary;

  /// Text on a green header / splash (same as [onPrimary]).
  final Color textAppbar;

  /// amber — live / your turn / delays. Use only for things that need attention.
  final Color active;

  /// Frosted card on the green header. Text on it is [textAppbar].
  final Color glassBackground;

  /// Text and icons on green buttons and the slip stub.
  final Color onPrimary;

  /// Borders, dividers, slip tear line, empty progress.
  final Color line;

  /// "Call amber" (same as [active]; named for readability).
  final Color amber;

  /// red — errors, destructive actions, nav count badge.
  final Color error;

  /// Background of danger buttons and "Full" / "No-show" badges.
  final Color errorBackground;

  /// Amber wash behind warning banners, "Live" pill, "Not arrived" badge.
  final Color warningBackground;

  /// Text on [warningBackground].
  final Color warningText;

  /// Input placeholder text.
  final Color placeholder;

  @override
  AppColor copyWith({
    Color? primary,
    Color? secondary,
    Color? screenBackground,
    Color? primaryLightVersion,
    Color? cardBackground,
    Color? lightVersionOfPrimaryLightVersion,
    Color? textPrimary,
    Color? textSecondary,
    Color? textAppbar,
    Color? active,
    Color? glassBackground,
    Color? onPrimary,
    Color? line,
    Color? amber,
    Color? error,
    Color? errorBackground,
    Color? warningBackground,
    Color? warningText,
    Color? placeholder,
  }) {
    return AppColor(
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      screenBackground: screenBackground ?? this.screenBackground,
      primaryLightVersion: primaryLightVersion ?? this.primaryLightVersion,
      cardBackground: cardBackground ?? this.cardBackground,
      lightVersionOfPrimaryLightVersion:
      lightVersionOfPrimaryLightVersion ?? this.lightVersionOfPrimaryLightVersion,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textAppbar: textAppbar ?? this.textAppbar,
      active: active ?? this.active,
      glassBackground: glassBackground ?? this.glassBackground,
      onPrimary: onPrimary ?? this.onPrimary,
      line: line ?? this.line,
      amber: amber ?? this.amber,
      error: error ?? this.error,
      errorBackground: errorBackground ?? this.errorBackground,
      warningBackground: warningBackground ?? this.warningBackground,
      warningText: warningText ?? this.warningText,
      placeholder: placeholder ?? this.placeholder,
    );
  }

  /// Smooth fade when switching light ↔ dark (was a hard jump before).
  @override
  AppColor lerp(covariant ThemeExtension<AppColor>? other, double t) {
    if (other is! AppColor) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppColor(
      primary: l(primary, other.primary),
      secondary: l(secondary, other.secondary),
      screenBackground: l(screenBackground, other.screenBackground),
      primaryLightVersion: l(primaryLightVersion, other.primaryLightVersion),
      cardBackground: l(cardBackground, other.cardBackground),
      lightVersionOfPrimaryLightVersion:
      l(lightVersionOfPrimaryLightVersion, other.lightVersionOfPrimaryLightVersion),
      textPrimary: l(textPrimary, other.textPrimary),
      textSecondary: l(textSecondary, other.textSecondary),
      textAppbar: l(textAppbar, other.textAppbar),
      active: l(active, other.active),
      glassBackground: l(glassBackground, other.glassBackground),
      onPrimary: l(onPrimary, other.onPrimary),
      line: l(line, other.line),
      amber: l(amber, other.amber),
      error: l(error, other.error),
      errorBackground: l(errorBackground, other.errorBackground),
      warningBackground: l(warningBackground, other.warningBackground),
      warningText: l(warningText, other.warningText),
      placeholder: l(placeholder, other.placeholder),
    );
  }
}

/// Light — Design A "Serial Slip".
class DefaultColor extends AppColor {
  DefaultColor()
      : super(
    primary: const Color(0xFF0E5A4A), // accent (ward green)
    secondary: const Color(0xFF5E716B), // muted

    screenBackground: const Color(0xFFF3F7F5), // bg (clinic white)
    primaryLightVersion: const Color(0xFF9DBDB2),

    cardBackground: const Color(0xFFFFFFFF), // surface
    lightVersionOfPrimaryLightVersion: const Color(0xFFD7EAE3), // accent-2 (mint wash)

    textPrimary: const Color(0xFF14231F), // ink
    textSecondary: const Color(0xFF5E716B), // muted
    textAppbar: const Color(0xFFFFFFFF),
    active: const Color(0xFFE9A21B), // amber

    // Dark green glass so the white header text stays readable.
    glassBackground: const Color(0xFF0E5A4A).withValues(alpha: 0.30),

    onPrimary: const Color(0xFFFFFFFF),
    line: const Color(0xFFD3DFDA),
    amber: const Color(0xFFE9A21B),
    error: const Color(0xFFC23B32),
    errorBackground: const Color(0xFFFBE7E4),
    warningBackground: const Color(0xFFFCEFD3),
    warningText: const Color(0xFF6B4600),
    placeholder: const Color(0xFF9AABA5),
  );
}

/// Kept so old `AppTheme().emeraldGreen` calls still work.
/// It is now the same as the light design.
@Deprecated('Use DefaultColor (light) or DarkColor (dark).')
class EmeraldColor extends DefaultColor {}

/// Dark — Design A "Serial Slip, dark".
class DarkColor extends AppColor {
  DarkColor()
      : super(
    primary: const Color(0xFF4CC09E), // accent (lifted green)
    secondary: const Color(0xFF8FA39C), // muted

    screenBackground: const Color(0xFF0F1A17), // bg (night)
    primaryLightVersion: const Color(0xFF3D6157),

    cardBackground: const Color(0xFF16231F), // surface
    lightVersionOfPrimaryLightVersion: const Color(0xFF1B3A31), // accent-2

    textPrimary: const Color(0xFFE3EDE9), // ink
    textSecondary: const Color(0xFF8FA39C), // muted
    textAppbar: const Color(0xFF04201A), // dark text on the light green
    active: const Color(0xFFF0B13A), // amber

    // Light glass on the green header so the dark text stays readable.
    glassBackground: const Color(0xFFFFFFFF).withValues(alpha: 0.25),

    onPrimary: const Color(0xFF04201A),
    line: const Color(0xFF25352F),
    amber: const Color(0xFFF0B13A),
    error: const Color(0xFFF07167),
    errorBackground: const Color(0xFF3A1E1C),
    warningBackground: const Color(0xFF3A2E14),
    warningText: const Color(0xFFF3C46B),
    placeholder: const Color(0xFF5E716B),
  );
}