import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// P37 · Offline banner. Wrap the whole app once (MaterialApp.builder);
/// a bar slides in at the top on every screen when the internet goes away.
///
///   builder: (context, child) => ConnectivityBanner(child: child!),
class ConnectivityBanner extends StatefulWidget {
  final Widget child;

  const ConnectivityBanner({super.key, required this.child});

  @override
  State<ConnectivityBanner> createState() => _ConnectivityBannerState();
}

class _ConnectivityBannerState extends State<ConnectivityBanner> {
  StreamSubscription<List<ConnectivityResult>>? _sub;
  bool _offline = false;
  DateTime _lastOnline = DateTime.now();

  @override
  void initState() {
    super.initState();
    Connectivity().checkConnectivity().then(_update);
    _sub = Connectivity().onConnectivityChanged.listen(_update);
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  void _update(List<ConnectivityResult> results) {
    final offline = results.isEmpty || results.every((r) => r == ConnectivityResult.none);
    if (!mounted || offline == _offline) return;
    setState(() {
      if (offline) _lastOnline = DateTime.now();
      _offline = offline;
    });
  }

  String get _time {
    final h = _lastOnline.hour % 12 == 0 ? 12 : _lastOnline.hour % 12;
    final m = _lastOnline.minute.toString().padLeft(2, '0');
    return '$h:$m ${_lastOnline.hour < 12 ? 'AM' : 'PM'}';
  }

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;
    final topInset = MediaQuery.paddingOf(context).top;

    // Light: dark ink bar. Dark: amber-brown bar.
    final bg = context.isDark ? c.warningBackground : c.textPrimary;
    final fg = context.isDark ? c.warningText : Colors.white;

    return Column(
      children: [
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          child: _offline
              ? Material(
            color: bg,
            child: Padding(
              // Bar sits under the status bar
              padding: EdgeInsets.fromLTRB(18, topInset + 8, 18, 8),
              child: Row(
                children: [
                  Icon(Icons.wifi_off_rounded, size: 16, color: fg),
                  const SizedBox(width: 8),
                  Expanded(child: AppText.small("You're offline. Showing data from $_time.", color: fg)),
                ],
              ),
            ),
          )
              : const SizedBox(width: double.infinity),
        ),
        Expanded(
          // The bar already covers the status bar, so pages shouldn't add that space again.
          child: MediaQuery.removePadding(
            context: context,
            removeTop: _offline,
            child: widget.child,
          ),
        ),
      ],
    );
  }
}