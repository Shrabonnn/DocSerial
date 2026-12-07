import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// P01 · Splash — design A "Serial Slip".
/// Light: green background, white slip mark.
/// Dark: night background, green slip mark.
///
/// Flow: intro animation → short hold → fade out → next page.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  // TODO: send to Home when a saved login token exists.
  static const String _nextRoute = RoutesName.welcome_screen_1;

  static const _holdTime = Duration(milliseconds: 900);

  late final AnimationController _intro = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  late final AnimationController _exit = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 350),
  );

  // Each part enters at its own time inside the intro (staggered).
  late final Animation<double> _markScale = Tween(begin: 0.6, end: 1.0).animate(
    CurvedAnimation(parent: _intro, curve: const Interval(0.0, 0.55, curve: Curves.elasticOut)),
  );
  late final Animation<double> _markFade = _interval(0.0, 0.3);
  late final Animation<double> _markTilt = Tween(begin: 0.0, end: -0.08).animate(
    CurvedAnimation(parent: _intro, curve: const Interval(0.2, 0.7, curve: Curves.easeOutBack)),
  );
  late final Animation<double> _title = _interval(0.3, 0.7);
  late final Animation<double> _subtitle = _interval(0.45, 0.85);
  late final Animation<double> _spinner = _interval(0.7, 1.0);

  Animation<double> _interval(double begin, double end) => CurvedAnimation(
    parent: _intro,
    curve: Interval(begin, end, curve: Curves.easeOutCubic),
  );

  @override
  void initState() {
    super.initState();
    _run();
  }

  Future<void> _run() async {
    await _intro.forward();
    await Future.delayed(_holdTime);
    if (!mounted) return;

    await _exit.forward();
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(_nextRoute);
  }

  @override
  void dispose() {
    _intro.dispose();
    _exit.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.Appcolor;
    final isDark = context.isDark;

    final background = isDark ? color.screenBackground : color.primary;
    final textColor = isDark ? color.textPrimary : color.onPrimary;
    final markBackground = isDark ? color.primary : color.cardBackground;
    final markText = isDark ? color.onPrimary : color.primary;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Background is dark in both modes, so status bar icons stay light.
      value: SystemUiOverlayStyle.light.copyWith(statusBarColor: Colors.transparent),
      child: Scaffold(
        backgroundColor: background,
        body: SafeArea(
          // Exit: content fades out and grows a little before the page changes.
          child: AnimatedBuilder(
            animation: _exit,
            builder: (context, child) => Opacity(
              opacity: 1 - _exit.value,
              child: Transform.scale(scale: 1 + _exit.value * 0.06, child: child),
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedBuilder(
                    animation: _intro,
                    builder: (context, child) => Opacity(
                      opacity: _markFade.value,
                      child: Transform.rotate(
                        angle: _markTilt.value,
                        child: Transform.scale(scale: _markScale.value, child: child),
                      ),
                    ),
                    child: _SerialMark(background: markBackground, textColor: markText),
                  ),
                  const SizedBox(height: AppSizes.sectionGap),

                  _FadeUp(
                    animation: _title,
                    child: AppText.display(
                      'Doctor Serial',
                      size: AppSizes.fit(context, AppSizes.display),
                      fontWeight: FontWeight.w700,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: AppSizes.smallGap),

                  _FadeUp(
                    animation: _subtitle,
                    child: Column(
                      children: [
                        AppText.body('ডাক্তার সিরিয়াল', color: textColor.withValues(alpha: 0.8)),
                        const SizedBox(height: AppSizes.smallGap),
                        AppText.body('Kashful General Hospital', color: textColor.withValues(alpha: 0.8)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),

                  FadeTransition(
                    opacity: _spinner,
                    child: SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: textColor,
                        backgroundColor: textColor.withValues(alpha: 0.3),
                      ),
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

/// Fades a child in while it slides up a little.
class _FadeUp extends StatelessWidget {
  const _FadeUp({required this.animation, required this.child});

  final Animation<double> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween(begin: const Offset(0, 0.4), end: Offset.zero).animate(animation),
        child: child,
      ),
    );
  }
}

/// The "01" slip — the app's logo mark. Tilt is animated by the parent.
class _SerialMark extends StatelessWidget {
  const _SerialMark({required this.background, required this.textColor});

  final Color background;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      width: 130,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: AppText.serial('01', color: textColor),
      ),
    );
  }
}