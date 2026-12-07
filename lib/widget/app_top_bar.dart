import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// Screen header: back button in a small box + title.
///
///   AppTopBar(title: 'Create account')
///   AppTopBar(title: 'Your patient profile', showBack: false)
class AppTopBar extends StatelessWidget {
  final String title;
  final bool showBack;
  final Widget? action; // right side (e.g. "Save")

  const AppTopBar({super.key, this.title = '', this.showBack = true, this.action});

  @override
  Widget build(BuildContext context) {
    final appColor = context.Appcolor;

    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 10),
      child: Row(
        children: [
          if (showBack) ...[
            InkWell(
              onTap: () => Navigator.maybePop(context),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: appColor.cardBackground,
                  border: Border.all(color: appColor.line),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.chevron_left, size: 22, color: appColor.textPrimary),
              ),
            ),
            const SizedBox(width: 8),
          ],
          Expanded(child: AppText.title(title, maxLines: 1)),
          if (action != null) action!,
        ],
      ),
    );
  }
}
