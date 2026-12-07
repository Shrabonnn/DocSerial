import 'dart:async';

import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/view/queue/live_queue_screen.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_snackbar.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ── Sample data (replace with API data) ──
const _serial = '19';
const _room = 'Room 304';
const _doctor = 'Dr. Arif Rahman';
const _confirmTime = 180; // seconds (3 min)

// Dark brown text on amber, same in light and dark mode
const _ink = Color(0xFF2C1E00);

/// P31 · It's your turn — full-screen amber call with a 3-minute countdown.
class YourTurnScreen extends StatefulWidget {
  const YourTurnScreen({super.key});

  @override
  State<YourTurnScreen> createState() => _YourTurnScreenState();
}

class _YourTurnScreenState extends State<YourTurnScreen> {
  int _secondsLeft = _confirmTime;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    HapticFeedback.heavyImpact(); // buzz when the screen opens

    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_secondsLeft <= 1) {
        t.cancel();
        _timeUp();
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // Not confirmed in time → moved to the end of the queue (P32)
  void _timeUp() {
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, RoutesName.live_queue_screen, arguments: QueueState.missed);
  }

  void _imHere() {
    _timer?.cancel();
    // TODO: confirm via API
    AppSnackBar.show(context, 'Confirmed. Please go to $_room.', type: SnackType.success);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;
    final time = '${_secondsLeft ~/ 60}:${(_secondsLeft % 60).toString().padLeft(2, '0')}';

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark, // dark status bar icons on amber
      child: Scaffold(
        backgroundColor: c.amber,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 40, 22, 20),
            child: Column(
              children: [
                const AppText.body("It's your turn", size: 15, fontWeight: FontWeight.w700, color: _ink),

                // Serial pops in
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.6, end: 1),
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.elasticOut,
                  builder: (_, s, child) => Transform.scale(scale: s, child: child),
                  child: AppText.serial(_serial, size: AppSizes.fit(context, 120), color: _ink),
                ),

                const AppText.title('Please go to $_room', size: 24, color: _ink, textAlign: TextAlign.center),
                const SizedBox(height: 4),
                AppText.body('$_doctor is ready for you.', color: _ink.withValues(alpha: 0.8)),
                const SizedBox(height: 18),

                // Countdown ring
                SizedBox(
                  width: 110,
                  height: 110,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CircularProgressIndicator(
                        value: _secondsLeft / _confirmTime,
                        strokeWidth: 6,
                        color: _ink,
                        backgroundColor: _ink.withValues(alpha: 0.15),
                      ),
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AppText.title(time, size: 26, color: _ink),
                            const AppText.caption('left to confirm', color: _ink),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(),
                AppButton(
                  title: "I'm here",
                  height: 56,
                  radius: 16,
                  fontSize: 17,
                  backgroundColor: _ink,
                  foregroundColor: const Color(0xFFFFF3D6),
                  onPressed: _imHere,
                ),
                const SizedBox(height: 10),
                AppText.small(
                  "If you don't confirm, the next serial is called and you move to the end of the queue.",
                  color: _ink.withValues(alpha: 0.8),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}