import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/view/welcome_screen/welcome_layout.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// P04 · Welcome 3 — get called at the right time.
class WelcomeScreen3 extends StatelessWidget {
  const WelcomeScreen3({super.key});

  @override
  Widget build(BuildContext context) {
    return WelcomeLayout(
      index: 2,
      art: const _NotificationsArt(),
      title: 'Get called at the right time',
      body: "We notify you when your turn is near and when it's time to go in, so you can wait wherever you like.",
      buttons: [
        AppButton(
          title: 'Get started',
          onPressed: () => Navigator.pushNamed(context, RoutesName.create_account_screen),
        ),
        const SizedBox(height: AppSizes.itemGap),
        AppButton(
          title: 'I already have an account',
          onPressed: () => Navigator.pushNamed(context, RoutesName.login_screen),
          backgroundColor: Colors.transparent,
          foregroundColor: context.Appcolor.primary,
          borderColor: context.Appcolor.line,
        ),
      ],
    );
  }
}

// ───────────── Art ─────────────

class _NotificationsArt extends StatelessWidget {
  const _NotificationsArt();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _PushCard(time: 'now', title: "It's your turn", text: 'Serial #19 · Please go to Room 304'),
        const SizedBox(height: 10),
        // Older notification: faded and a bit smaller.
        Opacity(
          opacity: 0.55,
          child: Transform.scale(
            scale: 0.96,
            child: const _PushCard(time: '6 min ago', title: 'Your turn is near', text: '3 patients ahead of you'),
          ),
        ),
      ],
    );
  }
}

class _PushCard extends StatelessWidget {
  const _PushCard({required this.time, required this.title, required this.text});

  final String time, title, text;

  @override
  Widget build(BuildContext context) {
    final color = context.Appcolor;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: color.cardBackground,
        border: Border.all(color: color.line),
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: context.isDark ? 0.5 : 0.08),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText.caption('Doctor Serial · $time', fontWeight: FontWeight.w600),
          AppText.body(title, fontWeight: FontWeight.w600),
          AppText.label(text, fontWeight: FontWeight.w400),
        ],
      ),
    );
  }
}
