import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

import '../../widget/app_snackbar.dart';

/// P28 · Cancel booking — destructive action confirmed in a bottom sheet.
///
///   showCancelBookingSheet(context, serial: '07');
Future<void> showCancelBookingSheet(BuildContext context, {required String serial}) {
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
              AppText.title('Cancel serial #$serial?', size: 20),
              const SizedBox(height: 4),
              AppText.body(
                'Your Tuesday serial with Dr. Arif Rahman will be released. You can book again if serials are left.',
                color: c.textSecondary,
              ),
              const SizedBox(height: 12),

              AppButton(
                title: 'Cancel booking',
                backgroundColor: c.errorBackground,
                foregroundColor: c.error,
                onPressed: () {
                  // TODO: call cancel API first
                  final messenger = ScaffoldMessenger.of(context); // grab before leaving the page
                  Navigator.pop(sheetContext); // close sheet
                  Navigator.pop(context); // back to My bookings
                  AppSnackBar.show(context, 'Serial #$serial cancelled', type: SnackType.success);
                },
              ),
              const SizedBox(height: 12),
              AppButton(
                title: 'Keep booking',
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