import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_text_field.dart';
import 'package:flutter/material.dart';

/// A05 · Add walk-in
Future<void> showAddWalkInSheet(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    showDragHandle: true,
    isScrollControlled: true, // lets the sheet move above the keyboard
    builder: (_) => const _AddWalkInSheet(),
  );
}

class _AddWalkInSheet extends StatefulWidget {
  const _AddWalkInSheet();

  @override
  State<_AddWalkInSheet> createState() => _AddWalkInSheetState();
}

class _AddWalkInSheetState extends State<_AddWalkInSheet> {
  bool _paid = true;

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20, 0, 20, 22 + MediaQuery.viewInsetsOf(context).bottom),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppText.title('Add walk-in', size: 20),
            const SizedBox(height: 14),
            const AppTextField(label: 'Name', hint: 'e.g. Mizanur Rahman'),
            const SizedBox(height: 14),
            const Row(
              children: [
                Expanded(child: AppTextField(label: 'Phone', hint: '01XXX-XXXXXX', keyboardType: TextInputType.phone)),
                SizedBox(width: 10),
                Expanded(child: AppTextField(label: 'Age (optional)', hint: 'e.g. 47', keyboardType: TextInputType.number)),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(child: AppText.body('Serial', color: c.textSecondary)),
                const AppText.serial('20', size: 22),
              ],
            ),
            CheckboxListTile(
              value: _paid,
              onChanged: (v) => setState(() => _paid = v!),
              title: const AppText.body('Fee paid (৳800)', fontWeight: FontWeight.w500),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
              activeColor: c.primary,
              checkColor: c.onPrimary,
            ),
            const SizedBox(height: 4),
            AppButton(title: 'Add to queue', onPressed: () => Navigator.pop(context)),
          ],
        ),
      ),
    );
  }
}