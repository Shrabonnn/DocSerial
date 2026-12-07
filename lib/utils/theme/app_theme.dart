import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:doctor_queue/utils/theme/app_color.dart';

import '../app_sizes.dart';

class AppTheme {
  ThemeData get light => _base(DefaultColor(), isDark: false);

  /// Same as [light] now (the design has one green theme). Kept so old calls still compile.
  @Deprecated('Use light.')
  ThemeData get emeraldGreen => light;

  ThemeData get dark => _base(DarkColor(), isDark: true);

  ThemeData _base(AppColor color, {required bool isDark}) {
    final baseTheme = isDark ? ThemeData.dark() : ThemeData.light();

    final scheme = (isDark ? const ColorScheme.dark() : const ColorScheme.light()).copyWith(
      primary: color.primary,
      onPrimary: color.onPrimary,
      primaryContainer: color.lightVersionOfPrimaryLightVersion,
      onPrimaryContainer: color.primary,
      secondary: color.primary,
      onSecondary: color.onPrimary,
      tertiary: color.amber,
      surface: color.cardBackground,
      onSurface: color.textPrimary,
      onSurfaceVariant: color.textSecondary,
      outline: color.line,
      outlineVariant: color.line,
      error: color.error,
      onError: color.onPrimary,
    );

    return ThemeData(
      useMaterial3: false,
      brightness: isDark ? Brightness.dark : Brightness.light,
      extensions: [color],
      colorScheme: scheme,
      primaryColor: color.primary,

      // No white flash between pages.
      scaffoldBackgroundColor: color.screenBackground,
      canvasColor: color.screenBackground,
      cardColor: color.cardBackground,
      dividerColor: color.line,
      dialogTheme: DialogThemeData(backgroundColor: color.cardBackground),

      textTheme: AppFonts.textTheme(baseTheme.textTheme).apply(
        bodyColor: color.textPrimary,
        displayColor: color.textPrimary,
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: color.screenBackground,
        foregroundColor: color.textPrimary,
        elevation: 0,
        iconTheme: IconThemeData(color: color.textPrimary),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: color.cardBackground,
        hintStyle: TextStyle(color: color.placeholder, fontSize: 14),
        labelStyle: TextStyle(color: color.textSecondary),
        errorStyle: TextStyle(color: color.error, fontSize: 12),
        isCollapsed: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.inputRadius),
          borderSide: BorderSide(color: color.line, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.inputRadius),
          borderSide: BorderSide(color: color.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.inputRadius),
          borderSide: BorderSide(color: color.error, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.inputRadius),
          borderSide: BorderSide(color: color.error, width: 1.5),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.inputRadius),
          borderSide: BorderSide(color: color.line, width: 1.5),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: color.primary,
          foregroundColor: color.onPrimary,
          disabledBackgroundColor: color.primary.withValues(alpha: 0.4),
          disabledForegroundColor: color.onPrimary.withValues(alpha: 0.8),
          elevation: 0,
          minimumSize: const Size.fromHeight(AppSizes.buttonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.buttonRadius),
          ),
          textStyle: const TextStyle(
            fontSize: AppSizes.buttonText,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // Ghost button: green text, line border.
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: color.primary,
          side: BorderSide(color: color.line, width: 1.5),
          minimumSize: const Size.fromHeight(AppSizes.buttonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.buttonRadius),
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: color.primary),
      ),

      checkboxTheme: CheckboxThemeData(
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        visualDensity: const VisualDensity(
          horizontal: VisualDensity.minimumDensity,
          vertical: VisualDensity.minimumDensity,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
        fillColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.selected)) return color.primary;
          return Colors.transparent;
        }),
        checkColor: WidgetStatePropertyAll(color.onPrimary),
        side: WidgetStateBorderSide.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return BorderSide(color: color.primary, width: 2);
          }
          return BorderSide(color: color.line, width: 2);
        }),
      ),

      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.selected)) return color.primary;
          return color.line;
        }),
      ),

      iconTheme: IconThemeData(color: color.textPrimary),

      dividerTheme: DividerThemeData(
        color: color.line,
        thickness: 1,
        indent: 0,
        endIndent: 0,
      ),

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: color.primary,
        foregroundColor: color.onPrimary,
        iconSize: 24,
        elevation: 2,
        shape: const CircleBorder(),
      ),

      switchTheme: SwitchThemeData(
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        thumbColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.selected)) return color.onPrimary;
          return color.textSecondary;
        }),
        trackColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.selected)) return color.primary;
          return color.line;
        }),
        trackOutlineColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.selected)) return Colors.transparent;
          return color.textSecondary.withValues(alpha: 0.4);
        }),
      ),

      chipTheme: ChipThemeData(
        backgroundColor: color.cardBackground,
        selectedColor: color.primary,
        labelStyle: TextStyle(color: color.textPrimary, fontSize: 13, fontWeight: FontWeight.w500),
        secondaryLabelStyle: TextStyle(color: color.onPrimary, fontSize: 13, fontWeight: FontWeight.w500),
        side: BorderSide(color: color.line, width: 1.5),
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
      ),

      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: color.cardBackground,
        selectedItemColor: color.primary,
        unselectedItemColor: color.textSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: color.cardBackground,
        indicatorColor: color.lightVersionOfPrimaryLightVersion,
        height: 80,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(color: color.primary, size: 22);
          }
          return IconThemeData(color: color.textSecondary, size: 22);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return TextStyle(color: color.textPrimary, fontSize: 11.5, fontWeight: FontWeight.w700);
          }
          return TextStyle(color: color.textSecondary, fontSize: 11.5, fontWeight: FontWeight.w500);
        }),
      ),

      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: color.cardBackground,
        modalBackgroundColor: color.cardBackground,
        dragHandleColor: color.line,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),

      snackBarTheme: SnackBarThemeData(
        backgroundColor: color.textPrimary,
        contentTextStyle: TextStyle(color: color.screenBackground, fontSize: 13.5),
        actionTextColor: color.amber,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.inputRadius)),
      ),

      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: color.primary,
        linearTrackColor: color.line,
        circularTrackColor: color.line,
        strokeWidth: 4.0,
        refreshBackgroundColor: color.cardBackground,
      ),
    );
  }
}

/// Every Google font of the app, in one place.
///
/// GoogleFonts downloads a font from the internet the first time. A widget
/// test has no internet, so the download fails and the test fails. Tests set
/// [useGoogleFonts] to false (in setUpAll) and get plain styles with the same
/// size, weight and color.
class AppFonts {
  AppFonts._();

  /// false in widget tests.
  static bool useGoogleFonts = true;

  /// App text theme (Inter).
  static TextTheme textTheme(TextTheme base) =>
      useGoogleFonts ? GoogleFonts.getTextTheme('Inter', base) : base;

  /// Brand font (Libre Baskerville): the "Storio" title and the school name.
  static TextStyle brand({
    Color? color,
    FontWeight? fontWeight,
    double? fontSize,
    double? height,
  }) {
    if (!useGoogleFonts) {
      return TextStyle(color: color, fontWeight: fontWeight, fontSize: fontSize, height: height);
    }
    return GoogleFonts.libreBaskerville(
      color: color,
      fontWeight: fontWeight,
      fontSize: fontSize,
      height: height,
    );
  }
}