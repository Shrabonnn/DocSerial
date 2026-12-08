import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_chip.dart';
import 'package:doctor_queue/widget/app_snackbar.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_text_field.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:flutter/material.dart';

// ── Sample data (replace with API data) ──
const _member = (name: 'Ayesha Begum', firstName: 'Ayesha', relation: 'Mother');
const String? _upcomingBooking = 'Serial #03 with Dr. Farhana Akter on Thu 3 Dec'; // null = no upcoming booking

const _relations = ['Mother', 'Father', 'Spouse', 'Child', 'Other'];

/// Edit a family member + P41 · Remove family member (blocked).
/// A profile with upcoming bookings can't be removed until they're cancelled.
class EditFamilyMemberScreen extends StatefulWidget {
  const EditFamilyMemberScreen({super.key});

  @override
  State<EditFamilyMemberScreen> createState() => _EditFamilyMemberScreenState();
}

class _EditFamilyMemberScreenState extends State<EditFamilyMemberScreen> {
  final _nameC = TextEditingController(text: _member.name);
  String _relation = _member.relation;

  @override
  void dispose() {
    _nameC.dispose();
    super.dispose();
  }

  void _save() {
    // TODO: save via API
    AppSnackBar.show(context, 'Profile saved', type: SnackType.success);
    Navigator.pop(context);
  }

  void _remove() {
    if (_upcomingBooking != null) {
      _showBlockedSheet();
    } else {
      // TODO: remove via API (add a confirm sheet like Cancel booking)
      AppSnackBar.show(context, '${_member.firstName} removed', type: SnackType.success);
      Navigator.pop(context);
    }
  }

  // P41 · blocked sheet
  void _showBlockedSheet() {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        final c = sheetContext.Appcolor;

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.title('${_member.firstName} has an upcoming booking', size: 20),
                const SizedBox(height: 4),
                AppText.body(
                  '$_upcomingBooking. Cancel it first, then you can remove her profile.',
                  color: c.textSecondary,
                ),
                const SizedBox(height: 12),
                AppButton(
                  title: 'View booking',
                  onPressed: () {
                    Navigator.pop(sheetContext);
                    Navigator.pushNamed(context, RoutesName.booking_detail_screen);
                  },
                ),
                const SizedBox(height: 12),
                AppButton(
                  title: 'Keep profile',
                  backgroundColor: Colors.transparent,
                  foregroundColor: c.primary,
                  borderColor: c.line,
                  onPressed: () => Navigator.pop(sheetContext),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: _member.name,
              action: TextButton(onPressed: _save, child: const AppText.link('Save')),
            ),
            Expanded(
              child: ListView(
                padding: AppSizes.pagePadding,
                children: [
                  AppTextField(label: 'Full name', controller: _nameC),
                  const SizedBox(height: 14),
                  const AppText.label('Relation'),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final r in _relations)
                        AppChip(title: r, isSelected: _relation == r, onTap: () => setState(() => _relation = r)),
                    ],
                  ),

                  // Remove area, kept away from Save
                  const SizedBox(height: 26),
                  Divider(height: 1, color: c.line),
                  const SizedBox(height: 14),
                  AppText.body('Remove ${_member.firstName}', fontWeight: FontWeight.w600),
                  const AppText.small('Past visits stay in the hospital records.'),
                  const SizedBox(height: 12),
                  AppButton(
                    title: 'Remove from family',
                    icon: Icons.person_remove_outlined,
                    backgroundColor: c.errorBackground,
                    foregroundColor: c.error,
                    onPressed: _remove,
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