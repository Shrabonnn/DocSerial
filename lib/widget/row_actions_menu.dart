import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:flutter/material.dart';

/// One line in the ⋮ menu.
class RowAction {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isDanger; // red

  const RowAction({required this.icon, required this.title, required this.onTap, this.isDanger = false});
}

/// ⋮ button at the end of a list row.
///
///   RowActionsMenu(actions: [RowAction(icon: Icons.edit_outlined, title: 'Edit details', onTap: () {})])
class RowActionsMenu extends StatelessWidget {
  final List<RowAction> actions;

  const RowActionsMenu({super.key, required this.actions});

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return PopupMenuButton<RowAction>(
      onSelected: (a) => a.onTap(),
      color: c.cardBackground,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: c.line),
      ),
      itemBuilder: (_) => [
        for (final a in actions)
          PopupMenuItem(
            value: a,
            child: Row(
              children: [
                Icon(a.icon, size: 16, color: a.isDanger ? c.error : c.textPrimary),
                const SizedBox(width: 10),
                AppText.body(a.title, color: a.isDanger ? c.error : c.textPrimary, fontWeight: FontWeight.w500),
              ],
            ),
          ),
      ],
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 12, 4, 12),
        child: Icon(Icons.more_vert, size: 20, color: c.textPrimary),
      ),
    );
  }
}