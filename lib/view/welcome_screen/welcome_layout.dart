import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Shared layout for the 3 welcome screens: Skip, art, title, text, dots, buttons.
/// Swipe left = Next, swipe right = Back.
class WelcomeLayout extends StatelessWidget {
  const WelcomeLayout({
    required this.index,
    required this.art,
    required this.title,
    required this.body,
    required this.buttons,
    this.onNext,
    this.onSkip,
  });

  final int index; // 0, 1, 2 — which dot is active
  final Widget art;
  final String title;
  final String body;
  final List<Widget> buttons;
  final VoidCallback? onNext;
  final VoidCallback? onSkip; // null = no Skip (last screen)

  @override
  Widget build(BuildContext context) {
    final color = context.Appcolor;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: context.isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: SafeArea(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onHorizontalDragEnd: (d) {
              final v = d.primaryVelocity ?? 0;
              if (v < -300) onNext?.call();
              if (v > 300) Navigator.maybePop(context);
            },
            // Scrolls only if the phone is too short; otherwise buttons sit at the bottom.
            child: LayoutBuilder(
              builder: (context, box) => SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: box.maxHeight),
                  child: IntrinsicHeight(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(22, 8, 22, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Align(
                            alignment: Alignment.centerRight,
                            child: onSkip != null
                                ? TextButton(
                              onPressed: onSkip,
                              child: AppText.body('Skip', color: color.textSecondary, fontWeight: FontWeight.w600),
                            )
                                : const SizedBox(height: 48),
                          ),
                          const SizedBox(height: 40),
                          _ArtEntrance(child: art),
                          const SizedBox(height: 30),
                          AppText.display(title, size: AppSizes.fit(context, 27)),
                          const SizedBox(height: AppSizes.smallPadding),
                          AppText.body(body, color: color.textSecondary),
                          const Spacer(),
                          _Dots(active: index),
                          const SizedBox(height: AppSizes.itemGap),
                          ...buttons,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Art floats up and settles into its -3° tilt after the page arrives.
class _ArtEntrance extends StatelessWidget {
  const _ArtEntrance({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutBack,
      child: child,
      builder: (context, t, child) => Opacity(
        opacity: t.clamp(0.0, 1.0),
        child: Transform.translate(
          offset: Offset(0, (1 - t) * 24),
          child: Transform.rotate(angle: -0.05 * t, child: child),
        ),
      ),
    );
  }
}

/// Page dots. The active one grows into a pill.
class _Dots extends StatelessWidget {
  const _Dots({required this.active});

  final int active;

  @override
  Widget build(BuildContext context) {
    final color = context.Appcolor;

    return Row(
      children: List.generate(3, (i) {
        final on = i == active;
        return Padding(
          padding: const EdgeInsets.only(right: 6),
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 8, end: on ? 22 : 8),
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOutCubic,
            builder: (_, w, __) => Container(
              width: w,
              height: 8,
              decoration: BoxDecoration(
                color: on ? color.primary : color.line,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        );
      }),
    );
  }
}