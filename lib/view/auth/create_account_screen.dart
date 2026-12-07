import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_text_field.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/info_banner.dart';
import 'package:flutter/material.dart';

import '../../utils/app_sizes.dart';

/// P06 · Create account
class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _nameC = TextEditingController();
  final _emailC = TextEditingController();
  final _passwordC = TextEditingController();
  final _confirmC = TextEditingController();

  String? _nameError, _emailError, _passwordError, _confirmError;

  @override
  void dispose() {
    _nameC.dispose();
    _emailC.dispose();
    _passwordC.dispose();
    _confirmC.dispose();
    super.dispose();
  }

  void _createAccount() {
    final email = _emailC.text.trim();
    final password = _passwordC.text;

    /*setState(() {
      _nameError = _nameC.text.trim().isEmpty ? 'Enter your full name' : null;
      _emailError = !email.contains('@') ? 'Enter a valid email' : null;
      _passwordError = (password.length < 8 || !password.contains(RegExp(r'\d')))
          ? 'Use 8+ characters with a number.'
          : null;
      _confirmError = _confirmC.text != password ? "Passwords don't match" : null;
    });

    if ([_nameError, _emailError, _passwordError, _confirmError].any((e) => e != null)) return;
    */// TODO: call sign-up API.
    Navigator.pushNamedAndRemoveUntil(context, RoutesName.first_profile_screen, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Create account'),
            Expanded(
              child: SingleChildScrollView(
                padding:  AppSizes.pagePadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppTextField(label: 'Full name', hint: 'e.g. Rafiq Ahmed', controller: _nameC, errorText: _nameError),
                    const SizedBox(height: 14),
                    AppTextField(
                      label: 'Email',
                      hint: 'you@example.com',
                      controller: _emailC,
                      keyboardType: TextInputType.emailAddress,
                      errorText: _emailError,
                    ),
                    const SizedBox(height: 14),
                    AppTextField(
                      label: 'Password',
                      hint: 'At least 8 characters',
                      controller: _passwordC,
                      isPassword: true,
                      helperText: 'Use 8+ characters with a number.',
                      errorText: _passwordError,
                    ),
                    const SizedBox(height: 14),
                    AppTextField(
                      label: 'Confirm password',
                      hint: 'Re-enter password',
                      controller: _confirmC,
                      isPassword: true,
                      errorText: _confirmError,
                    ),
                    const SizedBox(height: 14),

                    const InfoBanner(
                      icon: Icons.person_outline,
                      text: 'Everyone signs up here as a patient. Hospital staff get admin access by accepting an invitation after they sign up.',
                    ),
                    const SizedBox(height: 8),
                    const AppText.small("By continuing you agree to the hospital's terms and privacy policy."),
                    const SizedBox(height: 12),

                    AppButton(title: 'Create account', onPressed: _createAccount),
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
