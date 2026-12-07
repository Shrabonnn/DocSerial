import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// One tab of the bottom nav.
class AppNavItem {
  final IconData icon;
  final IconData? activeIcon; // filled icon when selected (optional)
  final String label;
  final int badge; // red count, 0 = hidden

  const AppNavItem({required this.icon, this.activeIcon, required this.label, this.badge = 0});
}

/// Floating pill bottom nav. The selected tab grows into a mint capsule with its label.
/// Use with Scaffold(extendBody: true) so pages scroll behind it.
///
///   AppBottomNav(
///     items: const [AppNavItem(icon: Icons.home_outlined, label: 'Home'), ...],
///     currentIndex: _index,
///     onTap: (i) => setState(() => _index = i),
///   )
class AppBottomNav extends StatelessWidget {
  final List<AppNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final Color? backgroundColor;
  final Color? activeColor; // selected icon + label
  final Color? activeBackgroundColor; // selected capsule
  final Color? inactiveColor;

  const AppBottomNav({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    this.backgroundColor,
    this.activeColor,
    this.activeBackgroundColor,
    this.inactiveColor,
  });

  @override
  Widget build(BuildContext context) {
    final appColor = context.Appcolor;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: backgroundColor ?? appColor.cardBackground,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: appColor.line),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: context.isDark ? 0.5 : 0.12),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              for (int i = 0; i < items.length; i++)
                _NavButton(
                  item: items[i],
                  selected: i == currentIndex,
                  activeColor: activeColor ?? appColor.primary,
                  activeBackgroundColor: activeBackgroundColor ?? appColor.lightVersionOfPrimaryLightVersion,
                  inactiveColor: inactiveColor ?? appColor.textSecondary,
                  onTap: () {
                    if (i == currentIndex) return;
                    HapticFeedback.selectionClick();
                    onTap(i);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.item,
    required this.selected,
    required this.activeColor,
    required this.activeBackgroundColor,
    required this.inactiveColor,
    required this.onTap,
  });

  final AppNavItem item;
  final bool selected;
  final Color activeColor, activeBackgroundColor, inactiveColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? activeColor : inactiveColor;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        height: 44,
        padding: EdgeInsets.symmetric(horizontal: selected ? 16 : 12),
        decoration: BoxDecoration(
          color: selected ? activeBackgroundColor : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _IconWithBadge(icon: selected ? (item.activeIcon ?? item.icon) : item.icon, color: color, badge: item.badge),

            // Label slides open only for the selected tab
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              child: selected
                  ? Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: AppText.label(item.label, color: color, fontWeight: FontWeight.w700),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}

class _IconWithBadge extends StatelessWidget {
  const _IconWithBadge({required this.icon, required this.color, required this.badge});

  final IconData icon;
  final Color color;
  final int badge;

  @override
  Widget build(BuildContext context) {
    final appColor = context.Appcolor;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Icon(icon, size: 22, color: color),
        if (badge > 0)
          Positioned(
            top: -4,
            right: -8,
            child: Container(
              constraints: const BoxConstraints(minWidth: 17),
              height: 17,
              padding: const EdgeInsets.symmetric(horizontal: 4),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: appColor.error,
                borderRadius: BorderRadius.circular(9),
                border: Border.all(color: appColor.cardBackground, width: 2),
              ),
              child: Text(
                '$badge',
                style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700, height: 1),
              ),
            ),
          ),
      ],
    );
  }
}
