import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_text_field.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:flutter/material.dart';

import '../../../utils/app_sizes.dart';

/// P14 · Set new password. Rules tick while typing; Save works when all pass.
class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final _passwordC = TextEditingController();
  final _confirmC = TextEditingController();

  @override
  void dispose() {
    _passwordC.dispose();
    _confirmC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final password = _passwordC.text;

    final longEnough = password.length >= 8;
    final hasNumber = password.contains(RegExp(r'\d'));
    final matches = password.isNotEmpty && password == _confirmC.text;
    final allOk = longEnough && hasNumber && matches;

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
                    const AppText.display('Set a new password'),
                    const SizedBox(height: 14),

                    AppTextField(
                      label: 'New password',
                      controller: _passwordC,
                      isPassword: true,
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 14),
                    AppTextField(
                      label: 'Confirm new password',
                      controller: _confirmC,
                      isPassword: true,
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 14),

                    _Rule(text: 'At least 8 characters', ok: longEnough),
                    _Rule(text: 'Includes a number', ok: hasNumber),
                    _Rule(text: 'Passwords match', ok: matches),
                    const SizedBox(height: 12),

                    AppButton(
                      title: 'Save new password',
                      // TODO: call API before moving on.
                      onPressed: allOk
                          ? () => Navigator.pushReplacementNamed(context, RoutesName.password_changed_screen)
                          : null,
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

/// One password rule: green check when ok, red cross when not.
class _Rule extends StatelessWidget {
  const _Rule({required this.text, required this.ok});

  final String text;
  final bool ok;

  @override
  Widget build(BuildContext context) {
    final color = context.Appcolor;

    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(ok ? Icons.check : Icons.close, size: 14, color: ok ? color.primary : color.error),
          const SizedBox(width: 8),
          AppText.label(text, fontWeight: FontWeight.w400, color: ok ? color.textPrimary : color.textSecondary),
        ],
      ),
    );
  }
}
