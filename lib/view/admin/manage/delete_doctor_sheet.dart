import 'package:doctor_queue/widget/confirm_sheet.dart';
import 'package:flutter/material.dart';

/// A18 · no bookings → simple confirm
/// A19 · has bookings → delete is blocked, offer Hide or Cancel sessions
Future<void> showDeleteDoctorSheet(
    BuildContext context, {
      required String name,
      required int bookings,
      required VoidCallback onDelete,
      required VoidCallback onHide,
      required VoidCallback onCancelSessions,
    }) {
  if (bookings > 0) {
    return showConfirmSheet(
      context,
      title: '$name has $bookings upcoming bookings',
      text: 'Deleting now would leave those patients without a doctor.',
      primaryText: 'Hide, keep bookings',
      onPrimary: onHide,
      dangerText: 'Cancel sessions, notify patients',
      onDanger: onCancelSessions,
    );
  }

  return showConfirmSheet(
    context,
    icon: Icons.delete_outline,
    title: 'Delete $name?',
    text: 'There are no upcoming bookings. The schedule will be removed and patients won’t see this doctor.',
    dangerText: 'Delete doctor',
    onDanger: onDelete,
    cancelText: 'Keep doctor',
  );
}