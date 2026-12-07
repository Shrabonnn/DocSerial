import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/utils/theme/theme_ext.dart';
import 'package:doctor_queue/widget/app_button.dart';
import 'package:doctor_queue/widget/app_text.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:doctor_queue/widget/info_banner.dart';
import 'package:doctor_queue/widget/key_value_card.dart';
import 'package:flutter/material.dart';

/// Which state the live queue is in.
enum QueueState {
  notStarted, // P29 · doctor hasn't arrived
  running, // P30 · queue is moving
  missed, // P32 · user missed their turn, moved to the end
}

// ── Sample data (replace with API / live updates) ──
const _mySerial = 19;
const _nowServing = 7;
const _doctor = 'Dr. Arif Rahman';
const _room = '304, 3rd floor';

/// P29 / P30 / P32 · Live queue.
/// Open with: pushNamed(RoutesName.live_queue_screen, arguments: QueueState.running)
class LiveQueueScreen extends StatelessWidget {
  const LiveQueueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = ModalRoute.of(context)?.settings.arguments as QueueState? ?? QueueState.running;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'Live queue',
              action: state == QueueState.running ? const _LivePill() : null,
            ),
            Expanded(
              child: ListView(
                padding: AppSizes.pagePadding,
                children: switch (state) {
                  QueueState.notStarted => _notStarted(context),
                  QueueState.running => _running(context),
                  QueueState.missed => _missed(context),
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // P29 · Session not started — shows position only
  List<Widget> _notStarted(BuildContext context) {
    final c = context.Appcolor;

    return [
      const _QueueHero(label: 'Your serial', number: '$_mySerial', caption: '18 patients booked before you'),
      const SizedBox(height: 10),
      InfoBanner(
        icon: Icons.schedule,
        title: 'Session not started',
        text: "Starts 5:00 PM. We'll update when the doctor arrives.",
        backgroundColor: c.lightVersionOfPrimaryLightVersion,
        foregroundColor: c.primary,
        borderColor: Colors.transparent,
      ),
      const SizedBox(height: 8),
      const KeyValueCard(
        rows: [
          KeyValueRow(label: 'Doctor', value: _doctor),
          KeyValueRow(label: 'Room', value: _room),
        ],
      ),
      const SizedBox(height: 12),
      const AppText.small('Last updated 4:42 PM', textAlign: TextAlign.center),
    ];
  }

  // P30 · Running — patients ahead is the main number, time is a range
  List<Widget> _running(BuildContext context) {
    final c = context.Appcolor;

    return [
      const _QueueHero(
        label: 'Patients ahead of you',
        number: '${_mySerial - _nowServing}',
        caption: 'Around 6:10–6:30 PM',
        child: _QueueTrack(nowServing: _nowServing, mySerial: _mySerial),
      ),
      const SizedBox(height: 12),
      InfoBanner(
        icon: Icons.notifications_none,
        text: "We'll notify you when 3 patients are ahead.",
        backgroundColor: c.warningBackground,
        foregroundColor: c.warningText,
        borderColor: Colors.transparent,
      ),
      const SizedBox(height: 12),
      const AppText.small('Doctor arrived 5:12 PM · avg 8 min per patient', textAlign: TextAlign.center),
    ];
  }

  // P32 · Missed — moved to the end of the queue
  List<Widget> _missed(BuildContext context) {
    final c = context.Appcolor;

    return [
      InfoBanner(
        icon: Icons.schedule,
        title: 'You missed your turn',
        text: 'Serial #$_mySerial moved to the end of the queue. If you miss again, the booking is marked no-show.',
        backgroundColor: c.warningBackground,
        foregroundColor: c.warningText,
        borderColor: Colors.transparent,
      ),
      const SizedBox(height: 10),
      const _QueueHero(label: 'Patients ahead of you', number: '9', caption: 'Around 7:25–7:50 PM'),
      const SizedBox(height: 12),
      AppButton(title: "I'm at the hospital", onPressed: () {}), // TODO: tell the front desk via API
    ];
  }
}

/// Big centered number card.
class _QueueHero extends StatelessWidget {
  const _QueueHero({required this.label, required this.number, required this.caption, this.child});

  final String label;
  final String number;
  final String caption;
  final Widget? child; // extra content under the caption (queue track)

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 20, 12, 16),
      decoration: BoxDecoration(
        color: c.cardBackground,
        border: Border.all(color: c.line),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          AppText.small(label, fontWeight: FontWeight.w600),
          // Number animates when it changes (e.g. 12 → 11)
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (child, anim) => FadeTransition(
              opacity: anim,
              child: ScaleTransition(scale: Tween(begin: 0.8, end: 1.0).animate(anim), child: child),
            ),
            child: AppText.serial(number, key: ValueKey(number), size: AppSizes.fit(context, AppSizes.serialHero)),
          ),
          const SizedBox(height: 4),
          AppText.body(caption, color: c.primary, fontWeight: FontWeight.w600),
          if (child != null) child!,
        ],
      ),
    );
  }
}

/// Row of small squares: done, now serving (amber), waiting, you (wide green).
class _QueueTrack extends StatelessWidget {
  const _QueueTrack({required this.nowServing, required this.mySerial});

  final int nowServing;
  final int mySerial;

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    Color colorFor(int n) {
      if (n == mySerial) return c.primary;
      if (n == nowServing) return c.amber;
      if (n < nowServing) return c.primaryLightVersion;
      return c.line;
    }

    return Column(
      children: [
        const SizedBox(height: 16),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 5,
          runSpacing: 5,
          children: [
            for (int n = 1; n <= mySerial; n++)
              Container(
                width: n == mySerial ? 24 : 12,
                height: 12,
                decoration: BoxDecoration(color: colorFor(n), borderRadius: BorderRadius.circular(4)),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _Legend(label: 'Now serving', value: '#$nowServing'),
            _Legend(label: 'You', value: '#$mySerial'),
          ],
        ),
      ],
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.label, required this.value});

  final String label, value;

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Row(
      children: [
        AppText.label('$label ', fontWeight: FontWeight.w400, color: c.textSecondary),
        AppText.label(value),
      ],
    );
  }
}

/// Amber "● Live" pill with a soft pulsing dot.
class _LivePill extends StatefulWidget {
  const _LivePill();

  @override
  State<_LivePill> createState() => _LivePillState();
}

class _LivePillState extends State<_LivePill> with SingleTickerProviderStateMixin {
  late final _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))
    ..repeat(reverse: true);

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.Appcolor;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: c.warningBackground, borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FadeTransition(
            opacity: Tween(begin: 0.4, end: 1.0).animate(_pulse),
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: c.amber, shape: BoxShape.circle),
            ),
          ),
          const SizedBox(width: 6),
          AppText.small('Live', color: c.warningText, fontWeight: FontWeight.w700),
        ],
      ),
    );
  }
}