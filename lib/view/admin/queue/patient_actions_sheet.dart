import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// Opens when a patient row is tapped in Queue control.
Future<void> showPatientActionsSheet(
    BuildContext context, {
      required String serial,
      required String name,
      required String info,
    }) {
  return showModalBottomSheet(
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
              AppText.title('$serial · $name', size: 20),
              const SizedBox(height: 4),
              AppText.body(info, color: c.textSecondary),
              const SizedBox(height: 12),
              AppButton(title: 'Call now', onPressed: () => Navigator.pop(sheetContext)),
              const SizedBox(height: 12),
              AppButton(
                title: 'Mark paid',
                backgroundColor: c.lightVersionOfPrimaryLightVersion,
                foregroundColor: c.primary,
                onPressed: () => Navigator.pop(sheetContext),
              ),
              const SizedBox(height: 12),
              AppButton(
                title: 'Mark no-show',
                backgroundColor: c.errorBackground,
                foregroundColor: c.error,
                onPressed: () => Navigator.pop(sheetContext),
              ),
            ],
          ),
        ),
      );
    },
  );
}