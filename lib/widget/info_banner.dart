import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// Small note box with an icon. Default = white card, gray text, green icon.
///
///   InfoBanner(text: 'Hospital staff log in here too.', icon: Icons.verified_user_outlined)
///
///   // Green success banner
///   InfoBanner(
///     title: 'Ayesha Begum added',
///     text: 'You can now book serials for her.',
///     icon: Icons.check,
///     backgroundColor: context.Appcolor.lightVersionOfPrimaryLightVersion,
///     foregroundColor: context.Appcolor.primary,
///     borderColor: Colors.transparent,
///   )
class InfoBanner extends StatelessWidget {
  final String text;
  final String? title; // optional bold first line
  final IconData icon;
  final Color? backgroundColor;
  final Color? foregroundColor; // text color
  final Color? iconColor;
  final Color? borderColor;

  const InfoBanner({
    super.key,
    required this.text,
    this.title,
    this.icon = Icons.info_outline,
    this.backgroundColor,
    this.foregroundColor,
    this.iconColor,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final appColor = context.Appcolor;
    final fg = foregroundColor ?? appColor.textSecondary;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: backgroundColor ?? appColor.cardBackground,
        border: Border.all(color: borderColor ?? appColor.line),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(icon, size: 16, color: iconColor ?? foregroundColor ?? appColor.primary,fontWeight: FontWeight.w600,),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null) AppText.body(title!, color: fg, fontWeight: FontWeight.w600),
                AppText.small(text, color: fg),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
