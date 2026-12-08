import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_avatar.dart';
import 'package:doctor_queue/widget/app_divider.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/doctor_tile.dart';
import 'package:doctor_queue/widget/section_header.dart';
import 'package:flutter/material.dart';

// ── Sample data (replace with API data) ──
const _name = 'Rafiq Ahmed';
const _email = 'rafiq.ahmed@gmail.com';

const _family = [
  (initials: 'RA', name: 'Rafiq Ahmed', relation: 'Myself'),
  (initials: 'AB', name: 'Ayesha Begum', relation: 'Mother · 61 yrs'),
  (initials: 'RY', name: 'Raiyan Ahmed', relation: 'Son · 6 yrs'),
];

/// P35 · Profile & family
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          const AppTopBar(title: 'Profile', showBack: false),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 4, AppSizes.screenPadding, AppSizes.navBarSpace),
              children: [
                // Me
                const Row(
                  children: [
                    AppAvatar(initials: 'RA', size: 64),
                    SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText.title(_name),
                          AppText.small(_email),
                        ],
                      ),
                    ),
                  ],
                ),

                SectionHeader(
                  title: 'Family profiles',
                  actionText: 'Add',
                  onAction: () => Navigator.pushNamed(context, RoutesName.add_family_member_screen),
                ),
                for (final f in _family)
                  DoctorTile(
                    initials: f.initials,
                    name: f.name,
                    meta: f.relation,
                    trailing: Icon(Icons.chevron_right, size: 20, color: c.textSecondary),
                    onTap: () {
                      Navigator.pushNamed(context, RoutesName.edit_family_member_screen);
                    }, // TODO: open Edit family member
                  ),

                const SectionHeader(title: 'Settings'),
                _SettingsRow(icon: Icons.notifications_none, title: 'Notifications', subtitle: 'All on', onTap: () {}),
                _SettingsRow(icon: Icons.tune, title: 'Language and theme', subtitle: 'English · System', onTap: () {}),
                _SettingsRow(icon: Icons.lock_outline, title: 'Change password', onTap: () {}),
                _SettingsRow(
                  icon: Icons.logout,
                  title: 'Log out',
                  // TODO: clear saved token first
                  onTap: () => Navigator.pushNamedAndRemoveUntil(context, RoutesName.login_screen, (_) => false),
                ),
                _SettingsRow(
                  icon: Icons.delete_outline,
                  title: 'Delete account',
                  subtitle: 'Removes your data',
                  color: c.error,
                  onTap: () {
                    Navigator.pushNamed(context, RoutesName.delete_account_screen);
                  }, // TODO: open Delete account
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Settings row: mint icon tile, title, optional subtitle, chevron.
class _SettingsRow extends StatelessWidget {
  const _SettingsRow({required this.icon, required this.title, this.subtitle, this.color, required this.onTap});

  final IconData icon;
  final String title;
  final String? subtitle;
  final Color? color; // red for destructive rows
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: color != null ? c.errorBackground : c.lightVersionOfPrimaryLightVersion,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, size: 18, color: color ?? c.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText.body(title, fontWeight: FontWeight.w600, color: color),
                      if (subtitle != null) AppText.small(subtitle!),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, size: 20, color: c.textSecondary),
              ],
            ),
          ),
        ),
        const AppDivider(),
      ],
    );
  }
}
