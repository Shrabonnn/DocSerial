import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

/// "12 Mar 1994"
String formatDate(DateTime d) => '${d.day} ${_months[d.month - 1]} ${d.year}';

/// Opens a date picker for date of birth. Returns null if cancelled.
Future<DateTime?> pickDateOfBirth(BuildContext context) {
  final now = DateTime.now();
  return showDatePicker(
    context: context,
    initialDate: DateTime(now.year - 30),
    firstDate: DateTime(1900),
    lastDate: now,
  );
}

/// Bottom sheet with Male / Female / Other. Returns null if closed.
Future<String?> pickGender(BuildContext context) {
  return showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    builder: (context) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final g in ['Male', 'Female', 'Other'])
            ListTile(
              title: AppText.body(g),
              onTap: () => Navigator.pop(context, g),
            ),
        ],
      ),
    ),
  );
}
