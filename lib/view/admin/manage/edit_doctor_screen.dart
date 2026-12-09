import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/view/admin/manage/delete_doctor_sheet.dart';
import 'package:doctor_queue/widget/app_avatar.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_divider.dart';
import 'package:doctor_queue/widget/app_snackbar.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_text_field.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:flutter/material.dart';

/// A08 · Add / edit doctor
/// A17 · Hide and Delete at the bottom (edit only)
///
///   EditDoctorScreen()              // edit, fields filled
///   EditDoctorScreen(isNew: true)   // add, fields empty
class EditDoctorScreen extends StatefulWidget {
  const EditDoctorScreen({super.key, this.isNew = false});

  final bool isNew;

  @override
  State<EditDoctorScreen> createState() => _EditDoctorScreenState();
}

class _EditDoctorScreenState extends State<EditDoctorScreen> {
  // ── Sample data (replace with API data) ──
  late final _nameC = _field('Dr. Arif Rahman');
  late final _deptC = _field('Medicine');
  late final _degreesC = _field('MBBS, FCPS (Medicine)');
  late final _feeC = _field('800');
  late final _avgC = TextEditingController(text: '8'); // default for new doctors too
  late final _orderC = _field('2');
  late bool _featured = !widget.isNew;

  TextEditingController _field(String text) => TextEditingController(text: widget.isNew ? '' : text);

  @override
  void dispose() {
    for (final c in [_nameC, _deptC, _degreesC, _feeC, _avgC, _orderC]) {
      c.dispose();
    }
    super.dispose();
  }

  // Back to Manage with a message
  void _leave(String message) {
    Navigator.pop(context);
    AppSnackBar.show(context, message, type: SnackType.success);
  }

  void _askDelete() {
    showDeleteDoctorSheet(
      context,
      name: 'Dr. Arif Rahman',
      bookings: 23, // 0 = A18, more = A19
      onDelete: () => _leave('Dr. Arif Rahman deleted'),
      onHide: () => _leave('Dr. Arif Rahman hidden from patients'),
      onCancelSessions: () => _leave('Sessions cancelled, patients notified'),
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
              title: widget.isNew ? 'Add doctor' : 'Edit doctor',
              action: TextButton(onPressed: () => Navigator.pop(context), child: const AppText.link('Save')),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: AppSizes.pagePadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        AppAvatar(initials: widget.isNew ? '+' : 'AR', size: 64),
                        const SizedBox(width: 14),
                        AppText.link(widget.isNew ? 'Add photo' : 'Change photo'),
                      ],
                    ),
                    const SizedBox(height: 14),
                    AppTextField(label: 'Name', hint: 'e.g. Dr. Arif Rahman', controller: _nameC),
                    const SizedBox(height: 14),
                    AppTextField(
                      label: 'Department',
                      hint: 'Choose a department',
                      controller: _deptC,
                      readOnly: true,
                      onTap: () {}, // TODO: department picker
                      suffixIcon: Icon(Icons.keyboard_arrow_down, size: 20, color: c.textSecondary),
                    ),
                    const SizedBox(height: 14),
                    AppTextField(label: 'Degrees', hint: 'e.g. MBBS, FCPS', controller: _degreesC),
                    const SizedBox(height: 14),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: AppTextField(
                            label: 'Fee (৳)',
                            hint: 'e.g. 800',
                            controller: _feeC,
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: AppTextField(
                            label: 'Avg minutes',
                            helperText: 'Starting estimate',
                            controller: _avgC,
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    CheckboxListTile(
                      value: _featured,
                      onChanged: (v) => setState(() => _featured = v!),
                      title: const AppText.body('Show as featured on Home', fontWeight: FontWeight.w500),
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                      activeColor: c.primary,
                      checkColor: c.onPrimary,
                    ),
                    if (_featured) ...[
                      const SizedBox(height: 6),
                      AppTextField(
                        label: 'Featured order',
                        hint: 'e.g. 1',
                        controller: _orderC,
                        keyboardType: TextInputType.number,
                      ),
                    ],

                    // A17 · Remove this doctor
                    if (!widget.isNew) ...[
                      const AppDivider(space: 40),
                      const AppText.body('Remove this doctor', fontWeight: FontWeight.w600),
                      const SizedBox(height: 4),
                      const AppText.small(
                        'Hide keeps the doctor and history but removes them from the patient app. Delete is permanent.',
                      ),
                      const SizedBox(height: 12),
                      AppButton(
                        title: 'Hide from patients',
                        icon: Icons.visibility_off_outlined,
                        backgroundColor: c.lightVersionOfPrimaryLightVersion,
                        foregroundColor: c.primary,
                        onPressed: () => _leave('Dr. Arif Rahman hidden from patients'),
                      ),
                      const SizedBox(height: 12),
                      AppButton(
                        title: 'Delete doctor',
                        icon: Icons.delete_outline,
                        backgroundColor: c.errorBackground,
                        foregroundColor: c.error,
                        onPressed: _askDelete,
                      ),
                    ],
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