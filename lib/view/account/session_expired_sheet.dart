import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// P39 · Session expired — when the refresh token is no longer valid.
/// The page underneath stays visible. The user can't swipe it away; they must log in.
///
///   showSessionExpiredSheet(context);   // call when the API returns 401
Future<void> showSessionExpiredSheet(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    isDismissible: false,
    enableDrag: false,
    builder: (sheetContext) {
      final c = sheetContext.Appcolor;

      return PopScope(
        canPop: false, // Android back button can't close it either
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Lock in a mint circle
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(color: c.lightVersionOfPrimaryLightVersion, shape: BoxShape.circle),
                  child: Icon(Icons.lock_outline, size: 24, color: c.primary),
                ),
                const SizedBox(height: 10),
                const AppText.title('Please log in again', size: 20),
                const SizedBox(height: 4),
                AppText.body(
                  'You were logged out for security, for example after changing your password on another phone. Your bookings are safe.',
                  color: c.textSecondary,
                ),
                const SizedBox(height: 12),
                AppButton(
                  title: 'Log in',
                  // TODO: clear the saved token first
                  onPressed: () => Navigator.pushNamedAndRemoveUntil(sheetContext, RoutesName.login_screen, (_) => false),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}