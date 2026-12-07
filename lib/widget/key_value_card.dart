import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// Card with label–value rows and thin lines between them.
/// Used for booking summary, booking detail, queue rules.
///
///   KeyValueCard(rows: const [
///     KeyValueRow(label: 'Doctor', value: 'Dr. Arif Rahman', note: 'Medicine · Room 304'),
///     KeyValueRow(label: 'Fee', value: '৳800 · pay at hospital counter'),
///     KeyValueRow(label: 'Serial', value: '07', bigValue: true),   // big bold number
///   ])
class KeyValueCard extends StatelessWidget {
  final List<KeyValueRow> rows;

  const KeyValueCard({super.key, required this.rows});

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      decoration: BoxDecoration(
        color: c.cardBackground,
        border: Border.all(color: c.line),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          for (int i = 0; i < rows.length; i++) ...[
            rows[i],
            if (i < rows.length - 1) Divider(height: 1, color: c.line),
          ],
        ],
      ),
    );
  }
}

/// One row: gray label on the left, bold value (and optional small note) on the right.
class KeyValueRow extends StatelessWidget {
  final String label;
  final String value;
  final String? note;
  final bool bigValue; // true = big bold number (serial)

  const KeyValueRow({super.key, required this.label, required this.value, this.note, this.bigValue = false});

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText.body(label, size: 13.5, color: c.textSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                bigValue
                    ? AppText.title(value, size: 22, fontWeight: FontWeight.w800)
                    : AppText.body(value, size: 13.5, fontWeight: FontWeight.w600, textAlign: TextAlign.right),
                if (note != null) AppText.small(note!, textAlign: TextAlign.right),
              ],
            ),
          ),
        ],
      ),
    );
  }
}