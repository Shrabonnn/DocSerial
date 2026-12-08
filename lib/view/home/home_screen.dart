import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_avatar.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_search_field.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/doctor_tile.dart';
import 'package:doctor_queue/widget/empty_inline_card.dart';
import 'package:doctor_queue/widget/section_header.dart';
import 'package:doctor_queue/widget/serial_slip.dart';
import 'package:flutter/material.dart';

// ── Sample data (replace with API data) ──
const _userName = 'Rafiq';
const _hasBooking = true; // false = first-visit layout (P16)
const _nobodyToday = false; // true = no more sessions today (P43)

const _today = [
  (initials: 'AR', name: 'Dr. Arif Rahman', dept: 'Medicine', time: '5:00 PM', left: 11),
  (initials: 'TH', name: 'Dr. Tanvir Hasan', dept: 'Child Health', time: '6:00 PM', left: 4),
  (initials: 'SS', name: 'Dr. Sharmin Sultana', dept: 'Skin & VD', time: '7:30 PM', left: 20),
];

const _departments = ['Medicine', 'Cardiology', 'Child Health', 'Gynae & Obstetrics', 'Orthopaedics', 'Skin & VD'];

const _popular = [
  (initials: 'FA', name: 'Dr. Farhana Akter', dept: 'Gynae & Obstetrics', next: 'Tomorrow 10:00 AM'),
  (initials: 'KI', name: 'Dr. Kamrul Islam', dept: 'Orthopaedics', next: 'Wed 4:00 PM'),
];

/// P16 · Home (first visit), P17 · Home (with a booking), P43 · nobody sitting today.
class HomeScreen extends StatelessWidget {
  final VoidCallback? onSearchTap; // opens the Doctors tab
  final VoidCallback? onBookingsTap;

  const HomeScreen({super.key, this.onSearchTap, this.onBookingsTap});

  String get _greeting {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good morning';
    if (h < 17) return 'Good afternoon';
    return 'Good evening';
  }

  void _openDoctor(BuildContext context) => Navigator.pushNamed(context, RoutesName.doctor_detail_screen);

  @override
  Widget build(BuildContext context) {
    final today = _today.where((_) => !_nobodyToday).toList();

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 8, AppSizes.screenPadding, AppSizes.navBarSpace),
        children: [
          // Greeting + bell
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText.small(_greeting),
                    const AppText.display(_userName, size: 26),
                  ],
                ),
              ),
              _BellButton(onTap: () => Navigator.pushNamed(context, RoutesName.notifications_screen)),
            ],
          ),
          const SizedBox(height: 12),
          AppSearchField(readOnly: true, onTap: onSearchTap),
          const SizedBox(height: 10),

          if (_hasBooking) ...[
            // P17: today's booking on top
            SerialSlip(
              serial: '19',
              title: 'Dr. Arif Rahman',
              subtitle: 'Medicine',
              meta: 'Today · 5:00–9:00 PM',
              liveText: 'Now serving #7 · 12 ahead',
              onTap: onBookingsTap,
            ),
            const SizedBox(height: 12),
            AppButton(title: 'Open live queue', onPressed: () => Navigator.pushNamed(context, RoutesName.live_queue_screen)),
          ] else
          // P16: featured doctor
            _FeaturedCard(onTap: () => _openDoctor(context)),

          SectionHeader(title: 'Sitting today', actionText: today.isEmpty ? null : 'See all', onAction: onSearchTap),
          if (today.isEmpty) ...[
            // P43 · nobody left today
            const EmptyInlineCard(
              icon: Icons.calendar_today_outlined,
              title: 'No more sessions today',
              subtitle: 'Tomorrow: 9 doctors from 10:00 AM',
            ),
            const SizedBox(height: 12),
            AppButton(
              title: "See tomorrow's doctors",
              backgroundColor: context.Appcolor.lightVersionOfPrimaryLightVersion,
              foregroundColor: context.Appcolor.primary,
              onPressed: onSearchTap,
            ),
          ] else
            SizedBox(
              height: 168,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                itemCount: today.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (_, i) {
                  final d = today[i];
                  return _TodayCard(
                    initials: d.initials,
                    name: d.name,
                    dept: d.dept,
                    time: d.time,
                    left: d.left,
                    onTap: () => _openDoctor(context),
                  );
                },
              ),
            ),

          SectionHeader(title: 'Departments', actionText: 'All', onAction: onSearchTap),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 1.15,
            padding: EdgeInsets.zero,
            children: [
              for (final name in _departments)
                _DepartmentCard(
                  name: name,
                  onTap: () => Navigator.pushNamed(context, RoutesName.department_doctors_screen, arguments: name),
                ),
            ],
          ),

          const SectionHeader(title: 'Popular doctors'),
          for (final d in _popular)
            DoctorTile(
              initials: d.initials,
              name: d.name,
              subtitle: d.dept,
              meta: 'Next: ${d.next}',
              onTap: () => _openDoctor(context),
            ),
        ],
      ),
    );
  }
}

class _BellButton extends StatelessWidget {
  const _BellButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: c.cardBackground,
          border: Border.all(color: c.line),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(Icons.notifications_none, size: 20, color: c.textPrimary),
      ),
    );
  }
}

/// Dark card with this week's featured doctor.
class _FeaturedCard extends StatelessWidget {
  const _FeaturedCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;
    final dark = context.isDark;

    // Light: dark ink card. Dark: deep green card.
    final bg = dark ? c.lightVersionOfPrimaryLightVersion : c.textPrimary;
    final fg = dark ? c.textPrimary : Colors.white;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(18)),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.small('Featured this week', color: fg.withValues(alpha: 0.7)),
                const SizedBox(height: 2),
                AppText.title('Dr. Nusrat Jahan', size: 18, color: fg),
                AppText.label('Cardiology · sitting Sun, Tue, Thu', fontWeight: FontWeight.w400, color: fg.withValues(alpha: 0.85)),
                const SizedBox(height: 10),
                AppButton(
                  title: 'See sessions',
                  onPressed: onTap,
                  width: 120,
                  height: 34,
                  fontSize: 13,
                  backgroundColor: Colors.transparent,
                  foregroundColor: fg,
                  borderColor: fg.withValues(alpha: 0.3),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          AppAvatar(
            initials: 'NJ',
            size: 64,
            backgroundColor: dark ? c.screenBackground : const Color(0xFF2C4741),
            foregroundColor: dark ? c.primary : const Color(0xFFBFE3D6),
          ),
        ],
      ),
    );
  }
}

/// Small card in the "Sitting today" row.
class _TodayCard extends StatelessWidget {
  const _TodayCard({
    required this.initials,
    required this.name,
    required this.dept,
    required this.time,
    required this.left,
    required this.onTap,
  });

  final String initials, name, dept, time;
  final int left;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 140,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: c.cardBackground,
          border: Border.all(color: c.line),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppAvatar(initials: initials),
            const SizedBox(height: 6),
            AppText.body(name, size: 13.5, fontWeight: FontWeight.w600, maxLines: 2),
            AppText.small(dept, maxLines: 1),
            const Spacer(),
            AppText.small(time, color: c.textPrimary, fontWeight: FontWeight.w700),
            AppText.small('$left serials left', color: c.primary, fontWeight: FontWeight.w600),
          ],
        ),
      ),
    );
  }
}

class _DepartmentCard extends StatelessWidget {
  const _DepartmentCard({required this.name, required this.onTap});

  final String name;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        decoration: BoxDecoration(
          color: c.cardBackground,
          border: Border.all(color: c.line),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.local_hospital_outlined, size: 20, color: c.primary),
            const SizedBox(height: 6),
            AppText.small(name, color: c.textPrimary, textAlign: TextAlign.center, maxLines: 2),
          ],
        ),
      ),
    );
  }
}