import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_avatar.dart';
import 'package:doctor_queue/widget/app_badge.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/info_banner.dart';
import 'package:doctor_queue/widget/settings_row.dart';
import 'package:flutter/material.dart';

/// A24 · Admin profile — opens from the avatar on Today.
class AdminProfileScreen extends StatelessWidget {
  const AdminProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Profile'),
            Expanded(
              child: ListView(
                padding: AppSizes.pagePadding,
                children: [
                  // ── Sample data (replace with API data) ──
                  Row(
                    children: [
                      const AppAvatar(initials: 'SI', size: 64),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const AppText.title('Sadia Islam'),
                            const AppText.small('sadia@kashful.org'),
                            const SizedBox(height: 6),
                            AppBadge(text: 'Super admin', backgroundColor: c.textPrimary, foregroundColor: c.cardBackground),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const InfoBanner(icon: Icons.phone_android, text: 'Logged in on this phone since 8:02 AM'),
                  const SizedBox(height: 8),

                  // Super admin only
                  SettingsRow(
                    icon: Icons.people_outline,
                    title: 'Staff and invitations',
                    subtitle: 'Only you can invite',
                    onTap: () => Navigator.pushNamed(context, RoutesName.staff_screen),
                  ),
                  SettingsRow(icon: Icons.lock_outline, title: 'Change password', onTap: () {}),
                  SettingsRow(icon: Icons.tune, title: 'Language and theme', subtitle: 'English · System', onTap: () {}),
                  SettingsRow(
                    icon: Icons.logout,
                    title: 'Log out',
                    // TODO: clear saved token first
                    onTap: () => Navigator.pushNamedAndRemoveUntil(context, RoutesName.login_screen, (_) => false),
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