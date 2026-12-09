import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_text_field.dart';
import 'package:doctor_queue/widget/info_banner.dart';
import 'package:flutter/material.dart';

import '../../utils/app_sizes.dart';

/// P05 · Log in
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailC = TextEditingController();
  final _passwordC = TextEditingController();

  String? _emailError;
  String? _passwordError;

  @override
  void dispose() {
    _emailC.dispose();
    _passwordC.dispose();
    super.dispose();
  }

  void _login() {
   /* final email = _emailC.text.trim();

    setState(() {
      _emailError = email.isEmpty
          ? 'Enter your email'
          : (!email.contains('@') ? 'Enter a valid email' : null);
      _passwordError = _passwordC.text.isEmpty ? 'Enter your password' : null;
    });

    if (_emailError != null || _passwordError != null) return;
    */// TODO: call login API, then go to Home.
    // Wrong password from API → _passwordError = 'Password is incorrect. Try again or reset it.'
    Navigator.pushNamed(context, RoutesName.admin_home_screen); // TEST
  }

  @override
  Widget build(BuildContext context) {
    final color = context.Appcolor;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSizes.authPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AppText.display('Welcome back'),
              const SizedBox(height: 8),
              AppText.body(
                'Log in to book and track your serials at Kashful General Hospital.',
                color: color.textSecondary,
              ),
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
                controller: _passwordC,
                isPassword: true,
                errorText: _passwordError,
              ),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.pushNamed(context, RoutesName.forgot_password_screen),
                  child: const AppText.link('Forgot password?'),
                ),
              ),

              AppButton(title: 'Log in', onPressed: _login),
              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppText.body('New here? ', color: color.textSecondary),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, RoutesName.create_account_screen),
                    child: const AppText.link('Create an account'),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              const InfoBanner(
                icon: Icons.verified_user_outlined,
                text: "Hospital staff log in here too. If you were invited, you'll see the invitation after you log in.",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
