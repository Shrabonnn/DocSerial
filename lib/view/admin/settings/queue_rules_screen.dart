import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/key_value_card.dart';
import 'package:flutter/material.dart';

/// A12 · Queue rules
class QueueRulesScreen extends StatelessWidget {
  const QueueRulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Queue rules'),
            Expanded(
              child: ListView(
                padding: AppSizes.pagePadding,
                children: [
                  // ── Sample data (replace with API data) ──
                  const KeyValueCard(
                    rows: [
                      KeyValueRow(label: 'Confirm timeout', value: '3 min'),
                      KeyValueRow(label: 'Cancel / reschedule cutoff', value: '2 hours'),
                      KeyValueRow(label: 'Booking window', value: '7 days'),
                      KeyValueRow(label: 'Turn-near alert', value: '3 patients ahead'),
                      KeyValueRow(label: 'Second miss', value: 'Mark no-show'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const AppText.small("Changes apply to sessions that haven't started."),
                  const SizedBox(height: 12),
                  AppButton(title: 'Save rules', onPressed: () => Navigator.pop(context)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}