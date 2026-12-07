import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/session_card.dart';
import 'package:flutter/material.dart';

/// P24 · Session full — someone took the last serial while the user was confirming.
///
///   showSessionFullSheet(context, onBookOther: () { ... });
Future<void> showSessionFullSheet(BuildContext context, {required VoidCallback onBookOther}) {
  return showModalBottomSheet(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (sheetContext) {
      final c = sheetContext.Appcolor;

      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Red "!" circle
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: c.errorBackground, shape: BoxShape.circle),
                child: AppText.body('!', color: c.error, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              const AppText.title('This session just filled up', size: 20),
              const SizedBox(height: 4),
              AppText.body(
                'All 30 serials for Wednesday are booked. Pick another session with Dr. Arif Rahman.',
                color: c.textSecondary,
              ),
              const SizedBox(height: 10),

              // Next free session (sample)
              const Row(
                children: [
                  Expanded(
                    child: SessionCard(day: 'Thu', date: 'Dec 3', time: '5:00–9:00 PM', booked: 2, capacity: 30, isSelected: true),
                  ),
                  Expanded(child: SizedBox()),
                ],
              ),
              const SizedBox(height: 12),

              AppButton(
                title: 'Book Thursday',
                onPressed: () {
                  Navigator.pop(sheetContext);
                  onBookOther(); // TODO: book the Thursday session via API first
                },
              ),
              const SizedBox(height: 12),
              AppButton(
                title: 'Choose another doctor',
                backgroundColor: Colors.transparent,
                foregroundColor: c.primary,
                borderColor: c.line,
                onPressed: () {
                  Navigator.pop(sheetContext);
                  Navigator.popUntil(context, ModalRoute.withName(RoutesName.home_screen));
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}