import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/add_family_card.dart';
import 'package:doctor_queue/widget/app_avatar.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:flutter/material.dart';

// ── Sample data (replace with API data) ──
const _session = 'Dr. Arif Rahman · Tue 1 Dec · 5:00–9:00 PM';

const _patients = [
  (initials: 'RA', name: 'Rafiq Ahmed', info: 'Myself · 32 yrs'),
  (initials: 'AB', name: 'Ayesha Begum', info: 'Mother · 61 yrs'),
  (initials: 'RY', name: 'Raiyan Ahmed', info: 'Son · 6 yrs'),
];

/// P21 · Choose patient — which family profile the serial is for.
class ChoosePatientScreen extends StatefulWidget {
  const ChoosePatientScreen({super.key});

  @override
  State<ChoosePatientScreen> createState() => _ChoosePatientScreenState();
}

class _ChoosePatientScreenState extends State<ChoosePatientScreen> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Who is this serial for?'),
            Expanded(
              child: ListView(
                padding: AppSizes.pagePadding,
                children: [
                  // Small box with the picked session
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: c.cardBackground,
                      border: Border.all(color: c.line),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: AppText.label(_session, fontWeight: FontWeight.w400, color: c.textSecondary),
                  ),
                  const SizedBox(height: 4),

                  for (int i = 0; i < _patients.length; i++)
                    _PatientOption(
                      initials: _patients[i].initials,
                      name: _patients[i].name,
                      info: _patients[i].info,
                      isSelected: _selected == i,
                      onTap: () => setState(() => _selected = i),
                    ),

                  const SizedBox(height: 18),
                  AddFamilyCard(
                    title: 'Add family member',
                    onTap: () => Navigator.pushNamed(context, RoutesName.add_family_member_screen),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 10, AppSizes.screenPadding, 12),
          child: AppButton(
            title: 'Continue',
            // TODO: pass the picked patient to the next screen
            onPressed: () => Navigator.pushNamed(context, RoutesName.confirm_booking_screen),
          ),
        ),
      ),
    );
  }
}

/// Patient row with a radio circle on the right.
class _PatientOption extends StatelessWidget {
  const _PatientOption({
    required this.initials,
    required this.name,
    required this.info,
    required this.isSelected,
    required this.onTap,
  });

  final String initials, name, info;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(border: Border(bottom: BorderSide(color: c.line))),
        child: Row(
          children: [
            AppAvatar(initials: initials),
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
            // Radio: thick green ring when selected
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: isSelected ? c.primary : c.line, width: isSelected ? 6 : 2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}