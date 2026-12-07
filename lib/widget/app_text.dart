import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/app_theme.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// One text widget for the whole app. Pick a style, override only what you need.
///
///   AppText.display('Welcome back')
///   AppText.section('Sitting today')
///   AppText.body('Dr. Arif Rahman', fontWeight: FontWeight.w600)
///   AppText.small('Today · 5:00 PM')
///   AppText.serial('19', size: AppSizes.serialHero)
///
/// Headings + serials use Bricolage Grotesque, everything else Hind Siliguri.
class AppText extends StatelessWidget {
  const AppText.display(this.text, {super.key, this.size, this.color, this.fontWeight, this.maxLines, this.textAlign})
      : _style = _Style.display;

  /// App bar, sheet and empty-state titles.
  const AppText.title(this.text, {super.key, this.size, this.color, this.fontWeight, this.maxLines, this.textAlign})
      : _style = _Style.title;

  const AppText.section(this.text, {super.key, this.size, this.color, this.fontWeight, this.maxLines, this.textAlign})
      : _style = _Style.section;

  /// Body text. Use fontWeight: w600 for row titles (doctor name etc.).
  const AppText.body(this.text, {super.key, this.size, this.color, this.fontWeight, this.maxLines, this.textAlign})
      : _style = _Style.body;

  /// Field labels, chips, row subtitles.
  const AppText.label(this.text, {super.key, this.size, this.color, this.fontWeight, this.maxLines, this.textAlign})
      : _style = _Style.label;

  /// Meta, hints, dates — muted color.
  const AppText.small(this.text, {super.key, this.size, this.color, this.fontWeight, this.maxLines, this.textAlign})
      : _style = _Style.small;

  const AppText.caption(this.text, {super.key, this.size, this.color, this.fontWeight, this.maxLines, this.textAlign})
      : _style = _Style.caption;

  /// Green, tappable-looking text ("Forgot password?", "See all").
  const AppText.link(this.text, {super.key, this.size, this.color, this.fontWeight, this.maxLines, this.textAlign})
      : _style = _Style.link;

  /// Big serial numbers. Default size is the small slip (46).
  const AppText.serial(this.text, {super.key, this.size, this.color, this.fontWeight, this.maxLines, this.textAlign})
      : _style = _Style.serial;

  final String text;
  final double? size;
  final Color? color;
  final FontWeight? fontWeight;
  final int? maxLines;
  final TextAlign? textAlign;
  final _Style _style;

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    // Defaults per style: size, weight, color, heading font?, line height
    final (double s, FontWeight w, Color col, bool heading, double? h) = switch (_style) {
      _Style.display => (AppSizes.display, FontWeight.w600, c.textPrimary, true, 1.1),
      _Style.title => (AppSizes.appBarTitle, FontWeight.w600, c.textPrimary, true, null),
      _Style.section => (AppSizes.sectionTitle, FontWeight.w600, c.textPrimary, true, null),
      _Style.body => (AppSizes.body, FontWeight.w400, c.textPrimary, false, 1.45),
      _Style.label => (AppSizes.label, FontWeight.w600, c.textPrimary, false, null),
      _Style.small => (AppSizes.small, FontWeight.w400, c.textSecondary, false, null),
      _Style.caption => (AppSizes.caption, FontWeight.w500, c.textSecondary, false, null),
      _Style.link => (AppSizes.body, FontWeight.w600, c.primary, false, null),
      _Style.serial => (AppSizes.serialSlip, FontWeight.w800, c.textPrimary, true, 1.0),
    };

    final fontSize = size ?? s;

    final base = TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight ?? w,
      color: color ?? col,
      height: h,
      // Headings are slightly tight; serials very tight (-0.04em) with even-width digits.
      letterSpacing: _style == _Style.serial ? -0.04 * fontSize : (heading ? -0.01 * fontSize : null),
      fontFeatures: _style == _Style.serial ? const [FontFeature.tabularFigures()] : null,
    );

    return Text(
      text,
      maxLines: maxLines,
      overflow: maxLines != null ? TextOverflow.ellipsis : null,
      textAlign: textAlign,
      style: AppFonts.useGoogleFonts
          ? GoogleFonts.getFont(heading ? 'Bricolage Grotesque' : 'Hind Siliguri', textStyle: base)
          : base,
    );
  }
}

enum _Style { display, title, section, body, label, small, caption, link, serial }