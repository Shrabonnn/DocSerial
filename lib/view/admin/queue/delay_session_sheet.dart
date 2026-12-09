import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_chip.dart';
import 'package:doctor_queue/widget/app_divider.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_text_field.dart';
import 'package:flutter/material.dart';

// ── Sample data (replace with API data) ──
const _options = [
  (chip: '+15 min', newStart: '7:45 PM', button: 'Delay 15 minutes'),
  (chip: '+30 min', newStart: '8:00 PM', button: 'Delay 30 minutes'),
  (chip: '+1 hour', newStart: '8:30 PM', button: 'Delay 1 hour'),
  (chip: 'Custom', newStart: '—', button: 'Delay session'),
];

/// A06 · Delay or cancel session
Future<void> showDelaySessionSheet(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (_) => const _DelaySessionSheet(),
  );
}

class _DelaySessionSheet extends StatefulWidget {
  const _DelaySessionSheet();

  @override
  State<_DelaySessionSheet> createState() => _DelaySessionSheetState();
}

class _DelaySessionSheetState extends State<_DelaySessionSheet> {
  int _selected = 1; // +30 min

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;
    final option = _options[_selected];

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20, 0, 20, 22 + MediaQuery.viewInsetsOf(context).bottom),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppText.title('Doctor running late?', size: 20),
            const SizedBox(height: 4),
            AppText.body(
              'All 10 booked patients will get a notification with the new start time.',
              color: c.textSecondary,
            ),
            const SizedBox(height: 12),

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (int i = 0; i < _options.length; i++)
                  AppChip(
                    title: _options[i].chip,
                    isSelected: _selected == i,
                    onTap: () => setState(() => _selected = i),
                  ),
              ],
            ),
            if (option.chip == 'Custom') ...[
              const SizedBox(height: 12),
              const AppTextField(label: 'Minutes', hint: 'e.g. 45', keyboardType: TextInputType.number),
            ],
            const SizedBox(height: 14),

            Row(
              children: [
                Expanded(child: AppText.body('New start', color: c.textSecondary)),
                AppText.body(option.newStart, fontWeight: FontWeight.w600),
              ],
            ),
            const SizedBox(height: 14),
            AppButton(title: option.button, onPressed: () => Navigator.pop(context)),

            const AppDivider(space: 32),
            AppButton(
              title: 'Cancel this session',
              backgroundColor: c.errorBackground,
              foregroundColor: c.error,
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}