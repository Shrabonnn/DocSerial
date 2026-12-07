import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// Section title with an optional green link on the right.
///
///   SectionHeader(title: 'Sitting today', actionText: 'See all', onAction: () {})
class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionText;
  final VoidCallback? onAction;

  const SectionHeader({super.key, required this.title, this.actionText, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 22, bottom: 8),
      child: Row(
        children: [
          Expanded(child: AppText.section(title)),
          if (actionText != null)
            GestureDetector(onTap: onAction, child: AppText.link(actionText!, size: 13)),
        ],
      ),
    );
  }
}
