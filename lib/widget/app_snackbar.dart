import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

enum SnackType { success, error, warning, info }

/// Floating message card at the bottom. Sits above the bottom nav automatically.
///
///   AppSnackBar.show(context, 'Moved to Thursday', type: SnackType.success);
///   AppSnackBar.show(context, 'No internet connection', type: SnackType.error);
///   AppSnackBar.show(context, 'Dr. Kamrul Islam deleted', actionText: 'Undo', onAction: _undo);
///   AppSnackBar.show(context, 'Check your email', title: 'Code sent', type: SnackType.info);
class AppSnackBar {
  AppSnackBar._();

  static void show(
      BuildContext context,
      String message, {
        SnackType type = SnackType.info,
        String? title, // optional bold first line
        String? actionText, // e.g. 'Undo', 'Retry'
        VoidCallback? onAction,
        Duration duration = const Duration(seconds: 3),
      }) {
    final c = context.Appcolor;
    final messenger = ScaffoldMessenger.of(context);

    // Icon + color for each type
    final (IconData icon, Color color, Color tint) = switch (type) {
      SnackType.success => (Icons.check_circle_rounded, c.primary, c.lightVersionOfPrimaryLightVersion),
      SnackType.error => (Icons.error_rounded, c.error, c.errorBackground),
      SnackType.warning => (Icons.warning_rounded, c.warningText, c.warningBackground),
      SnackType.info => (Icons.info_rounded, c.textSecondary, c.line),
    };

    messenger.hideCurrentSnackBar(); // only one at a time

    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        elevation: 0,
        padding: EdgeInsets.zero,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        // Undo needs a little more time to tap
        duration: actionText != null ? const Duration(seconds: 5) : duration,
        content: Container(
          padding: const EdgeInsets.fromLTRB(12, 10, 6, 10),
          decoration: BoxDecoration(
            color: c.cardBackground,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: c.line),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: context.isDark ? 0.5 : 0.12),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              // Status icon in a tinted circle
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(color: tint, shape: BoxShape.circle),
                child: Icon(icon, size: 18, color: color),
              ),
              const SizedBox(width: 12),

              // Title + message
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (title != null) AppText.body(title, fontWeight: FontWeight.w600, maxLines: 1),
                    AppText.label(message, fontWeight: FontWeight.w500, maxLines: 2),
                  ],
                ),
              ),

              // Action (Undo / Retry)
              if (actionText != null)
                TextButton(
                  onPressed: () {
                    messenger.hideCurrentSnackBar();
                    onAction?.call();
                  },
                  child: AppText.label(actionText, color: color == c.textSecondary ? c.primary : color, fontWeight: FontWeight.w700),
                )
              else
              // Close
                IconButton(
                  onPressed: messenger.hideCurrentSnackBar,
                  visualDensity: VisualDensity.compact,
                  icon: Icon(Icons.close, size: 18, color: c.textSecondary),
                ),
            ],
          ),
        ),
      ),
    );
  }
}