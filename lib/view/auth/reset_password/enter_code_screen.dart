import 'dart:async';

import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/otp_input.dart';
import 'package:flutter/material.dart';

import '../../../utils/app_sizes.dart';

/// P12 · Enter code  (P13 "wrong / expired" = same screen with _error)
/// Gets the email from route arguments.
class EnterCodeScreen extends StatefulWidget {
  const EnterCodeScreen({super.key});

  @override
  State<EnterCodeScreen> createState() => _EnterCodeScreenState();
}

class _EnterCodeScreenState extends State<EnterCodeScreen> {
  String _code = '';
  String? _error; // e.g. 'This code has expired. Request a new one.'

  int _secondsLeft = 60;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _secondsLeft = 60;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_secondsLeft == 0) {
        t.cancel();
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  void _resend() {
    // TODO: call API to send a new code.
    setState(() => _error = null);
    _startTimer();
  }

  void _verify() {
    // TODO: check the code with the API. Wrong → setState(() => _error = 'Wrong code. Try again.');
    Navigator.pushNamed(context, RoutesName.new_password_screen);
  }

  @override
  Widget build(BuildContext context) {
    final color = context.Appcolor;
    final email = ModalRoute.of(context)?.settings.arguments as String? ?? 'your email';
    final time = '0:${_secondsLeft.toString().padLeft(2, '0')}';

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: AppSizes.titlePagePadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const AppText.display('Check your email'),
                    const SizedBox(height: 8),
                    AppText.body('We sent a 6-digit code to $email.', color: color.textSecondary),
                    const SizedBox(height: 18),

                    OtpInput(
                      hasError: _error != null,
                      onChanged: (code) => setState(() {
                        _code = code;
                        _error = null;
                      }),
                    ),
                    const SizedBox(height: 8),

                    // Error, or the resend countdown
                    if (_error != null)
                      AppText.small(_error!, color: color.error)
                    else if (_secondsLeft > 0)
                      AppText.small('Resend code in $time')
                    else
                      Align(
                        alignment: Alignment.centerLeft,
                        child: GestureDetector(onTap: _resend, child: const AppText.link('Resend code')),
                      ),
                    const SizedBox(height: 12),

                    AppButton(
                      title: 'Verify code',
                      onPressed: _code.length == 6 ? _verify : null, // disabled until 6 digits
                    ),
                    Center(
                      child: TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const AppText.link('Wrong email? Change it'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
