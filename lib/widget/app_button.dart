import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// Reusable button. Everything is optional except title and onPressed.
/// Default = green button, full width, 46 high.
///
///   AppButton(title: 'Get started', onPressed: () {})
///   AppButton(title: 'Save', onPressed: () {}, width: 120, height: 40)
///   AppButton(title: 'Cancel', onPressed: () {}, backgroundColor: Colors.transparent,
///             foregroundColor: context.Appcolor.primary, borderColor: context.Appcolor.line)
class AppButton extends StatelessWidget {
  final String title;
  final VoidCallback? onPressed; // null = disabled
  final double? height;
  final double? width; // null = full width
  final Color? backgroundColor;
  final Color? foregroundColor; // text, icon and spinner color
  final Color? borderColor; // null = no border
  final double? radius;
  final double? fontSize;
  final FontWeight? fontWeight;
  final IconData? icon;
  final bool isLoading;

  const AppButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.height,
    this.width,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.radius,
    this.fontSize,
    this.fontWeight = FontWeight.w600,
    this.icon,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final appColor = context.Appcolor;

    final bg = backgroundColor ?? appColor.primary;
    final fg = foregroundColor ?? appColor.onPrimary;
    final disabled = onPressed == null;

    return Opacity(
      opacity: disabled ? 0.4 : 1,
      child: SizedBox(
        height: height ?? AppSizes.buttonHeight,
        width: width ?? double.infinity,
        child: Material(
          color: bg,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius ?? AppSizes.buttonRadius),
            side: borderColor != null ? BorderSide(color: borderColor!, width: 1.5) : BorderSide.none,
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: disabled || isLoading ? null : onPressed,
            splashColor: fg.withValues(alpha: 0.12),
            child: Center(
              child: isLoading
                  ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2.2, color: fg),
              )
                  : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: AppSizes.iconSmall, color: fg),
                    const SizedBox(width: 6),
                  ],
                  Flexible(
                    child: AppText.body(
                      title,
                      size: fontSize ?? AppSizes.buttonText,
                      fontWeight: fontWeight,
                      color: fg,
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}