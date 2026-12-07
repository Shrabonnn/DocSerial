import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// Gray bar with 2–4 options; the selected one is a white card.
///
///   AppSegmentedTabs(tabs: const ['Upcoming', 'Past'], currentIndex: _tab, onChanged: (i) => setState(() => _tab = i))
class AppSegmentedTabs extends StatelessWidget {
  final List<String> tabs;
  final int currentIndex;
  final ValueChanged<int> onChanged;

  const AppSegmentedTabs({super.key, required this.tabs, required this.currentIndex, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: context.isDark ? const Color(0xFF0B1310) : const Color(0xFFE2EAE7),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          for (int i = 0; i < tabs.length; i++)
            Expanded(
              child: GestureDetector(
                onTap: () => onChanged(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: i == currentIndex ? c.cardBackground : Colors.transparent,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: AppText.label(tabs[i], color: i == currentIndex ? c.textPrimary : c.textSecondary),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
