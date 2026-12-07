import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_text_field.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:flutter/material.dart';

import '../../../utils/app_sizes.dart';

/// P10 · Forgot password  (P11 "email not found" = same screen with errorText)
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailC = TextEditingController();
  String? _emailError;

  @override
  void dispose() {
    _emailC.dispose();
    super.dispose();
  }

  void _sendCode() {
    final email = _emailC.text.trim();
    setState(() => _emailError = !email.contains('@') ? 'Enter a valid email' : null);
    if (_emailError != null) return;

    // TODO: call API. If no account → _emailError = 'No account uses this email. Check the spelling or create an account.'
    Navigator.pushNamed(context, RoutesName.enter_code_screen, arguments: email);
  }

  @override
  Widget build(BuildContext context) {
    final color = context.Appcolor;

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
                    const AppText.display('Reset your password'),
                    const SizedBox(height: 8),
                    AppText.body("Enter the email you signed up with. We'll send a 6-digit code.", color: color.textSecondary),
                    const SizedBox(height: 14),

                    AppTextField(
                      label: 'Email',
                      hint: 'you@example.com',
                      controller: _emailC,
                      keyboardType: TextInputType.emailAddress,
                      errorText: _emailError,
                    ),
                    const SizedBox(height: 12),
                    AppButton(title: 'Send code', onPressed: _sendCode),
                    const SizedBox(height: 12),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AppText.body('Remembered it? ', color: color.textSecondary),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const AppText.link('Back to log in'),
                        ),
                      ],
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
