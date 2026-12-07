import 'package:flutter/material.dart';

/// Page transitions for the whole app. Use it in Routes.generateRoute:
///
///   return AppPageRoute(page: const WelcomeScreen1(), settings: settings);
///   return AppPageRoute(page: const HomeScreen(), settings: settings, transition: AppTransition.fade);
enum AppTransition {
  /// Default. New page slides in from the right and fades in; old page moves
  /// a little left and fades out. Use for normal forward steps.
  slide,

  /// Cross-fade. Use after splash, after login, or when switching tabs.
  fade,

  /// Slides up from below and fades in. Use for detail / form pages.
  slideUp,

  /// Fades in while growing slightly. Use for "done" pages (booking confirmed).
  scale,

  none,
}

class AppPageRoute<T> extends PageRouteBuilder<T> {
  AppPageRoute({
    required this.page,
    this.transition = AppTransition.slide,
    super.settings,
  }) : super(
    transitionDuration: const Duration(milliseconds: 380),
    reverseTransitionDuration: const Duration(milliseconds: 320),
    pageBuilder: (_, __, ___) => page,
    transitionsBuilder: (_, animation, secondaryAnimation, child) =>
        _build(transition, animation, secondaryAnimation, child),
  );

  final Widget page;
  final AppTransition transition;

  static Widget _build(
      AppTransition type,
      Animation<double> animation, // this page coming in / going back
      Animation<double> secondary, // this page leaving because a new one came on top
      Widget child,
      ) {
    final enter = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    final leave = CurvedAnimation(
      parent: secondary,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );

    switch (type) {
      case AppTransition.slide:
        return _leaving(
          leave,
          offset: const Offset(-0.12, 0),
          child: FadeTransition(
            opacity: enter,
            child: SlideTransition(
              position: Tween(begin: const Offset(0.25, 0), end: Offset.zero).animate(enter),
              child: child,
            ),
          ),
        );

      case AppTransition.fade:
        return _leaving(
          leave,
          child: FadeTransition(opacity: enter, child: child),
        );

      case AppTransition.slideUp:
        return _leaving(
          leave,
          scale: 0.97,
          child: FadeTransition(
            opacity: enter,
            child: SlideTransition(
              position: Tween(begin: const Offset(0, 0.08), end: Offset.zero).animate(enter),
              child: child,
            ),
          ),
        );

      case AppTransition.scale:
        return _leaving(
          leave,
          child: FadeTransition(
            opacity: enter,
            child: ScaleTransition(
              scale: Tween(begin: 0.94, end: 1.0).animate(enter),
              child: child,
            ),
          ),
        );

      case AppTransition.none:
        return child;
    }
  }

  /// How the old page moves out while the new page comes in.
  static Widget _leaving(
      Animation<double> leave, {
        required Widget child,
        Offset offset = Offset.zero,
        double scale = 1.0,
      }) {
    return FadeTransition(
      opacity: Tween(begin: 1.0, end: 0.0).animate(leave),
      child: SlideTransition(
        position: Tween(begin: Offset.zero, end: offset).animate(leave),
        child: ScaleTransition(
          scale: Tween(begin: 1.0, end: scale).animate(leave),
          child: child,
        ),
      ),
    );
  }
}