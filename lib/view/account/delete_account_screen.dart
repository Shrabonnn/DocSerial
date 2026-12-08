import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_snackbar.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_text_field.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/info_banner.dart';
import 'package:flutter/material.dart';

// ── Sample data (replace with API data) ──
const _willDelete = [
  'Your 3 family profiles',
  '2 upcoming bookings (serials released)',
  'Visit history and notifications',
];

/// P42 · Delete account (required by Google Play).
/// Upcoming bookings are cancelled and their serials released.
class DeleteAccountScreen extends StatefulWidget {
  const DeleteAccountScreen({super.key});

  @override
  State<DeleteAccountScreen> createState() => _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends State<DeleteAccountScreen> {
  final _passwordC = TextEditingController();
  String? _passwordError;
  bool _loading = false;

  @override
  void dispose() {
    _passwordC.dispose();
    super.dispose();
  }

  Future<void> _delete() async {
    setState(() => _passwordError = _passwordC.text.isEmpty ? 'Enter your password to confirm' : null);
    if (_passwordError != null) return;

    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 800)); // TODO: call delete API
    if (!mounted) return;
    setState(() => _loading = false);
    // Wrong password from API → setState(() => _passwordError = 'Password is incorrect');

    AppSnackBar.show(context, 'Your account was deleted', type: SnackType.info);
    Navigator.pushNamedAndRemoveUntil(context, RoutesName.login_screen, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Delete account'),
            Expanded(
              child: ListView(
                padding: AppSizes.pagePadding,
                children: [
                  AppText.body("This can't be undone. We'll delete:", color: c.textSecondary),
                  const SizedBox(height: 12),

                  // What gets deleted
                  for (final item in _willDelete)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        children: [
                          Icon(Icons.close, size: 14, color: c.error),
                          const SizedBox(width: 8),
                          Expanded(child: AppText.label(item, fontWeight: FontWeight.w400, color: c.textSecondary)),
                        ],
                      ),
                    ),
                  const SizedBox(height: 6),

                  InfoBanner(
                    icon: Icons.schedule,
                    text: 'The hospital keeps payment records it is legally required to keep.',
                    backgroundColor: c.warningBackground,
                    foregroundColor: c.warningText,
                    borderColor: Colors.transparent,
                  ),
                  const SizedBox(height: 14),

                  AppTextField(
                    label: 'Enter your password to confirm',
                    controller: _passwordC,
                    isPassword: true,
                    errorText: _passwordError,
                  ),
                  const SizedBox(height: 12),

                  AppButton(
                    title: 'Delete my account',
                    backgroundColor: c.errorBackground,
                    foregroundColor: c.error,
                    isLoading: _loading,
                    onPressed: _delete,
                  ),
                  const SizedBox(height: 12),
                  AppButton(
                    title: 'Keep my account',
                    backgroundColor: Colors.transparent,
                    foregroundColor: c.primary,
                    borderColor: c.line,
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}