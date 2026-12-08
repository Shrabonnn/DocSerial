import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/empty_state.dart';
import 'package:flutter/material.dart';

/// P34 · Notifications  (P47 = empty). Newest first; unread rows have an amber wash.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  // ── Sample data (replace with API data) ──
  // route = page to open on tap (null = nothing)
  final _items = [
    (icon: Icons.notifications_none, title: 'Your turn is near', text: '3 patients ahead for Dr. Arif Rahman. Please be near Room 304.', time: '6:02 PM', route: RoutesName.live_queue_screen, unread: true),
    (icon: Icons.schedule, title: 'Session reminder', text: "Dr. Arif Rahman's session starts at 5:00 PM.", time: '4:00 PM', route: RoutesName.live_queue_screen, unread: false),
    (icon: Icons.check, title: 'Booking confirmed', text: 'Serial #07 · Tue 1 Dec with Dr. Arif Rahman.', time: 'Yesterday', route: RoutesName.booking_detail_screen, unread: false),
    (icon: Icons.close, title: 'Session cancelled', text: "Dr. Sharmin Sultana's Sat session is cancelled. Please rebook.", time: '28 Nov', route: null, unread: false),
  ];

  final _read = <int>{}; // indexes the user has opened

  bool _isUnread(int i) => _items[i].unread && !_read.contains(i);

  @override
  Widget build(BuildContext context) {
    final hasUnread = List.generate(_items.length, _isUnread).any((u) => u);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'Notifications',
              action: hasUnread
                  ? TextButton(
                onPressed: () => setState(() => _read.addAll(List.generate(_items.length, (i) => i))),
                child: const AppText.link('Mark all read', size: 13),
              )
                  : null,
            ),
            Expanded(
              child: _items.isEmpty
                  ? const EmptyState(
                icon: Icons.notifications_none,
                title: 'No notifications yet',
                text: 'Booking confirmations, reminders and your-turn alerts will show up here.',
              )
                  : ListView.builder(
                padding: const EdgeInsets.only(bottom: 24),
                itemCount: _items.length,
                itemBuilder: (context, i) {
                  final n = _items[i];
                  return _NotificationRow(
                    icon: n.icon,
                    title: n.title,
                    text: n.text,
                    time: n.time,
                    unread: _isUnread(i),
                    onTap: () {
                      setState(() => _read.add(i));
                      if (n.route != null) Navigator.pushNamed(context, n.route!);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationRow extends StatelessWidget {
  const _NotificationRow({
    required this.icon,
    required this.title,
    required this.text,
    required this.time,
    required this.unread,
    required this.onTap,
  });

  final IconData icon;
  final String title, text, time;
  final bool unread;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return InkWell(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.screenPadding, vertical: 12),
        decoration: BoxDecoration(
          // Unread: amber wash fading to the right
          gradient: unread
              ? LinearGradient(colors: [context.isDark ? const Color(0xFF2E2712) : const Color(0xFFFCF3DE), c.screenBackground])
              : null,
          border: Border(bottom: BorderSide(color: c.line)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: c.lightVersionOfPrimaryLightVersion,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 18, color: c.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.body(title, fontWeight: FontWeight.w600),
                  AppText.label(text, fontWeight: FontWeight.w400),
                  const SizedBox(height: 2),
                  AppText.small(time),
                ],
              ),
            ),
            // Small amber dot for unread
            if (unread)
              Padding(
                padding: const EdgeInsets.only(top: 6, left: 8),
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(color: c.amber, shape: BoxShape.circle),
                ),
              ),
          ],
        ),
      ),
    );
  }
}