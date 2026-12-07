import 'package:doctor_queue/utils/pickers.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_chip.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_text_field.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:flutter/material.dart';

import '../../utils/app_sizes.dart';

/// P08 · Add family member
class AddFamilyMemberScreen extends StatefulWidget {
  const AddFamilyMemberScreen({super.key});

  @override
  State<AddFamilyMemberScreen> createState() => _AddFamilyMemberScreenState();
}

class _AddFamilyMemberScreenState extends State<AddFamilyMemberScreen> {
  static const _relations = ['Mother', 'Father', 'Spouse', 'Child', 'Other'];

  final _nameC = TextEditingController();
  final _dobC = TextEditingController();
  final _genderC = TextEditingController();
  final _phoneC = TextEditingController();

  String _relation = 'Mother';
  String? _nameError, _dobError, _genderError;

  @override
  void dispose() {
    _nameC.dispose();
    _dobC.dispose();
    _genderC.dispose();
    _phoneC.dispose();
    super.dispose();
  }

  Future<void> _pickDob() async {
    final date = await pickDateOfBirth(context);
    if (date != null) setState(() => _dobC.text = formatDate(date));
  }

  Future<void> _pickGender() async {
    final gender = await pickGender(context);
    if (gender != null) setState(() => _genderC.text = gender);
  }

  void _save() {
    setState(() {
      _nameError = _nameC.text.trim().isEmpty ? 'Enter the full name' : null;
      _dobError = _dobC.text.isEmpty ? 'Pick a date' : null;
      _genderError = _genderC.text.isEmpty ? 'Pick one' : null;
    });

    if ([_nameError, _dobError, _genderError].any((e) => e != null)) return;
    // TODO: save family member via API.
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final color = context.Appcolor;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Add family member'),
            Expanded(
              child: SingleChildScrollView(
                padding: AppSizes.pagePadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppText.body('Add anyone you book for. You can add more later from Profile.', color: color.textSecondary),
                    const SizedBox(height: 14),

                    AppTextField(label: 'Full name', hint: 'e.g. Ayesha Begum', controller: _nameC, errorText: _nameError),
                    const SizedBox(height: 14),

                    const AppText.label('Relation'),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final r in _relations)
                          AppChip(
                            title: r,
                            isSelected: _relation == r,
                            onTap: () => setState(() => _relation = r),
                          ),
                      ],
                    ),
                    const SizedBox(height: 14),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: AppTextField(
                            label: 'Date of birth',
                            hint: 'Pick date',
                            controller: _dobC,
                            readOnly: true,
                            onTap: _pickDob,
                            errorText: _dobError,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: AppTextField(
                            label: 'Gender',
                            hint: 'Select',
                            controller: _genderC,
                            readOnly: true,
                            onTap: _pickGender,
                            errorText: _genderError,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),

                    AppTextField(
                      label: 'Phone (optional)',
                      hint: '01XXX-XXXXXX',
                      controller: _phoneC,
                      keyboardType: TextInputType.phone,
                      helperText: 'Leave empty to use your number.',
                    ),
                    const SizedBox(height: 12),

                    AppButton(title: 'Save family member', onPressed: _save),
                    const SizedBox(height: 12),
                    AppButton(
                      title: 'Cancel',
                      onPressed: () => Navigator.pop(context),
                      backgroundColor: Colors.transparent,
                      foregroundColor: color.primary,
                      borderColor: color.line,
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
