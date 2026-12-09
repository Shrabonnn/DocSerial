import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// Bottom sheet with a red icon, title, text and up to three buttons.
/// Every button closes the sheet first.
///
///   // Delete confirm
///   showConfirmSheet(context, icon: Icons.delete_outline, title: 'Delete?', text: '...',
///       dangerText: 'Delete doctor', onDanger: _delete, cancelText: 'Keep doctor');
///
///   // Blocked: offer another way
///   showConfirmSheet(context, title: 'Medicine still has 8 doctors', text: '...',
///       primaryText: 'Move 8 doctors', onPrimary: _move);
Future<void> showConfirmSheet(
    BuildContext context, {
      IconData icon = Icons.priority_high,
      required String title,
      required String text,
      String? primaryText, // green button
      VoidCallback? onPrimary,
      String? dangerText, // red button
      VoidCallback? onDanger,
      String cancelText = 'Go back',
    }) {
  return showModalBottomSheet(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (sheetContext) {
      final c = sheetContext.Appcolor;

      void close([VoidCallback? action]) {
        Navigator.pop(sheetContext);
        action?.call();
      }

      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(color: c.errorBackground, shape: BoxShape.circle),
                child: Icon(icon, size: 18, color: c.error),
              ),
              const SizedBox(height: 8),
              AppText.title(title, size: 20),
              const SizedBox(height: 4),
              AppText.body(text, color: c.textSecondary),
              if (primaryText != null) ...[
                const SizedBox(height: 12),
                AppButton(title: primaryText, onPressed: () => close(onPrimary)),
              ],
              if (dangerText != null) ...[
                const SizedBox(height: 12),
                AppButton(
                  title: dangerText,
                  backgroundColor: c.errorBackground,
                  foregroundColor: c.error,
                  onPressed: () => close(onDanger),
                ),
              ],
              const SizedBox(height: 12),
              AppButton(
                title: cancelText,
                backgroundColor: Colors.transparent,
                foregroundColor: c.primary,
                borderColor: c.line,
                onPressed: close,
              ),
            ],
          ),
        ),
      );
    },
  );
}