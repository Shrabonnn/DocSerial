import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_avatar.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// List row: avatar, name, subtitle, gray meta line, and anything on the right.
/// Used for doctors, bookings, family profiles.
///
///   DoctorTile(initials: 'AR', name: 'Dr. Arif Rahman', subtitle: 'Medicine',
///              meta: 'Today 5:00 PM · ৳800', trailing: AppBadge(text: '11 left'))
class DoctorTile extends StatelessWidget {
  final String initials;
  final String name;
  final String? subtitle;
  final String? meta;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool showDivider;

  const DoctorTile({
    super.key,
    required this.initials,
    required this.name,
    this.subtitle,
    this.meta,
    this.trailing,
    this.onTap,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    final appColor = context.Appcolor;

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          border: showDivider ? Border(bottom: BorderSide(color: appColor.line)) : null,
        ),
        child: Row(
          children: [
            AppAvatar(initials: initials),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.body(name, fontWeight: FontWeight.w600, maxLines: 1),
                  if (subtitle != null) AppText.label(subtitle!, fontWeight: FontWeight.w400, maxLines: 1),
                  if (meta != null) AppText.small(meta!, maxLines: 1),
                ],
              ),
            ),
            if (trailing != null) ...[const SizedBox(width: 8), trailing!],
          ],
        ),
      ),
    );
  }
}
