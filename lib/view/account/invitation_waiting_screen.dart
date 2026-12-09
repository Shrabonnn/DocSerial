import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/otp_input.dart';
import 'package:flutter/material.dart';

/// A29 · Invitation waiting — after sign up / log in with an invited email.
class InvitationWaitingScreen extends StatefulWidget {
  const InvitationWaitingScreen({super.key});

  @override
  State<InvitationWaitingScreen> createState() => _InvitationWaitingScreenState();
}

class _InvitationWaitingScreenState extends State<InvitationWaitingScreen> {
  String _code = '';

  void _accept() {
    // TODO: call accept API. For now 000000 opens the expired page (A31).
    final route = _code == '000000' ? RoutesName.invitation_expired_screen : RoutesName.invitation_accepted_screen;
    Navigator.pushReplacementNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSizes.donePadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(color: c.lightVersionOfPrimaryLightVersion, shape: BoxShape.circle),
                child: Icon(Icons.mail_outline, size: 24, color: c.primary),
              ),
              const SizedBox(height: 20),
              const AppText.display('You have an invitation'),
              const SizedBox(height: 8),
              AppText.body(
                'Sadia Islam invited you to join Kashful General Hospital as an Admin.',
                color: c.textSecondary,
              ),
              const SizedBox(height: 8),
              const AppText.small("Enter the 6-digit code from the invitation email to confirm it's you."),
              const SizedBox(height: 18),

              OtpInput(onChanged: (code) => setState(() => _code = code)),
              const SizedBox(height: 18),

              AppButton(title: 'Accept and join as Admin', onPressed: _code.length == 6 ? _accept : null),
              const SizedBox(height: 12),
              AppButton(
                title: 'Not now, continue as patient',
                backgroundColor: Colors.transparent,
                foregroundColor: c.primary,
                borderColor: c.line,
                onPressed: () => Navigator.pushNamedAndRemoveUntil(context, RoutesName.home_screen, (_) => false),
              ),
              const SizedBox(height: 12),
              const AppText.small(
                'Accepting turns this account into a staff account. To book serials for yourself, use a personal email.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}