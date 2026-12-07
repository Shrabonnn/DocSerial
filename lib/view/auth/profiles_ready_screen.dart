import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/add_family_card.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/info_banner.dart';
import 'package:flutter/material.dart';

import '../../utils/app_sizes.dart';

/// P09 · Profiles ready
class ProfilesReadyScreen extends StatelessWidget {
  const ProfilesReadyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = context.Appcolor;

    // TODO: replace with the profiles from the API.
    const profiles = [
      (initials: 'RA', name: 'Rafiq Ahmed', info: 'You · 32 yrs · 01712-345678'),
      (initials: 'AB', name: 'Ayesha Begum', info: 'Mother · 61 yrs'),
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Your patient profiles', showBack: false),
            Expanded(
              child: SingleChildScrollView(
                padding: AppSizes.pagePadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Green success banner = InfoBanner with other colors
                    InfoBanner(
                      title: 'Ayesha Begum added',
                      text: 'You can now book serials for her.',
                      icon: Icons.check,
                      backgroundColor: color.lightVersionOfPrimaryLightVersion,
                      foregroundColor: color.primary,
                      borderColor: Colors.transparent,
                    ),
                    const SizedBox(height: 22),
                    AppText.section('Profiles · ${profiles.length}'),
                    const SizedBox(height: 8),

                    for (final p in profiles) _ProfileRow(initials: p.initials, name: p.name, info: p.info),

                    const SizedBox(height: 18),
                    AddFamilyCard(
                      title: 'Add another family member',
                      onTap: () => Navigator.pushNamed(context, RoutesName.add_family_member_screen),
                    ),
                    const SizedBox(height: 12),
                    AppButton(
                      title: 'Continue to Home',
                      onPressed: () {}, // TODO: go to Home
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

class _ProfileRow extends StatelessWidget {
  const _ProfileRow({required this.initials, required this.name, required this.info});

  final String initials, name, info;

  @override
  Widget build(BuildContext context) {
    final color = context.Appcolor;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: color.line))),
      child: Row(
        children: [
          // Avatar with initials
          Container(
            width: 42,
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.lightVersionOfPrimaryLightVersion,
              borderRadius: BorderRadius.circular(14),
            ),
            child: AppText.body(initials, color: color.primary, fontWeight: FontWeight.w700),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.body(name, fontWeight: FontWeight.w600),
                AppText.small(info),
              ],
            ),
          ),
          // Edit button
          InkWell(
            onTap: () {}, // TODO: open edit profile
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: color.cardBackground,
                border: Border.all(color: color.line),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.edit_outlined, size: 18, color: color.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
