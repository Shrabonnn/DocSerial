import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/pickers.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/add_family_card.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_text_field.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:flutter/material.dart';

import '../../utils/app_sizes.dart';

/// P07 · Your patient profile (first profile after sign-up)
class FirstProfileScreen extends StatefulWidget {
  const FirstProfileScreen({super.key});

  @override
  State<FirstProfileScreen> createState() => _FirstProfileScreenState();
}

class _FirstProfileScreenState extends State<FirstProfileScreen> {
  final _nameC = TextEditingController();
  final _dobC = TextEditingController();
  final _genderC = TextEditingController();
  final _phoneC = TextEditingController();

  String? _nameError, _dobError, _genderError, _phoneError;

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
      _phoneError = _phoneC.text.trim().length < 11 ? 'Enter a valid phone number' : null;
    });

    if ([_nameError, _dobError, _genderError, _phoneError].any((e) => e != null)) return;
    // TODO: save profile via API.
    Navigator.pushReplacementNamed(context, RoutesName.profiles_ready_screen);
  }

  @override
  Widget build(BuildContext context) {
    final color = context.Appcolor;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Your patient profile', showBack: false),
            Expanded(
              child: SingleChildScrollView(
                padding: AppSizes.pagePadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppText.body(
                      'Bookings are made for a profile. Start with yourself; you can add parents or children any time.',
                      color: color.textSecondary,
                    ),
                    const SizedBox(height: 14),

                    AppTextField(label: 'Full name', hint: 'e.g. Rafiq Ahmed', controller: _nameC, errorText: _nameError),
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
                      label: 'Phone',
                      hint: '01XXX-XXXXXX',
                      controller: _phoneC,
                      keyboardType: TextInputType.phone,
                      helperText: 'The front desk uses this to reach you.',
                      errorText: _phoneError,
                    ),
                    const SizedBox(height: 18),

                    AddFamilyCard(
                      title: 'Add a family member',
                      subtitle: 'Book for your mother, father or child',
                      onTap: () => Navigator.pushNamed(context, RoutesName.add_family_member_screen),
                    ),
                    const SizedBox(height: 12),

                    AppButton(title: 'Save and continue', onPressed: _save),
                    Center(
                      child: TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, RoutesName.home_screen);
                        }, // TODO: go to Home
                        child: const AppText.link('Skip family for now'),
                      ),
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
