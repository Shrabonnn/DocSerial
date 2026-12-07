import 'package:flutter/widgets.dart';

/// Sizes from Design A "Serial Slip" (design-notes.md). Values are logical px.
class AppSizes {
  AppSizes._();

  // =========================
  // Typography
  // =========================

  static const double serialHero = 96;   // w800  live queue / your turn number
  static const double serialSlip = 46;   // w800  serial on a slip
  static const double display = 30;      // w600  auth title, splash title
  static const double appBarTitle = 19;  // w600  app bar, empty-state title
  static const double sectionTitle = 17; // w600  "Sitting today", "Sessions"
  static const double buttonText = 15;   // w600  button
  static const double body = 14;         // w400  body, row title (w600)
  static const double label = 13;        // w600  field label, chip, row subtitle
  static const double small = 12;        // w400  meta, hint, error, badge
  static const double caption = 11;      // w500  nav label, chart label

  // =========================
  // Icons
  // =========================

  static const double icon = 20;
  static const double iconSmall = 16; // inside buttons, rows
  static const double iconNav = 22;

  // =========================
  // Padding
  // =========================

  static const double screenPadding = 18; // left/right of every screen
  static const double cardPadding = 14;
  static const double smallPadding = 8;

  /// Bottom space so content isn't hidden behind the bottom nav.
  static const double navBarSpace = 108;

  /// Page content padding. Change the top number here to move every page up/down.
  static const EdgeInsets pagePadding = EdgeInsets.fromLTRB(screenPadding, 16, screenPadding, 24);      // pages with a titled top bar
  static const EdgeInsets titlePagePadding = EdgeInsets.fromLTRB(screenPadding, 28, screenPadding, 24); // back button + big title
  static const EdgeInsets authPadding = EdgeInsets.fromLTRB(screenPadding, 68, screenPadding, 24);      // login (no top bar)
  static const EdgeInsets donePadding = EdgeInsets.fromLTRB(screenPadding, 56, screenPadding, 24);      // "done" pages



  // =========================
  // Vertical Spacing
  // =========================

  static const double sectionGap = 22; // above a section heading
  static const double itemGap = 12;    // between fields, buttons, cards
  static const double smallGap = 6;    // label ↔ field, title ↔ subtitle

  // =========================
  // Border Radius
  // =========================

  static const double inputRadius = 12;
  static const double buttonRadius = 14;
  static const double cardRadius = 16;
  static const double sheetRadius = 24;

  // =========================
  // Avatar
  // =========================

  static const double avatar = 42;      // list rows (radius 14)
  static const double avatarLarge = 64; // profile, featured (radius 20)

  // =========================
  // Height
  // =========================

  static const double buttonHeight = 46;
  static const double fieldHeight = 46;

  // =========================
  // Screen size
  // =========================

  /// Shrinks big text on small phones, grows it on tablets.
  /// Use only for serial numbers and big titles: AppSizes.fit(context, AppSizes.serialHero)
  static double fit(BuildContext context, double size) {
    final w = MediaQuery.sizeOf(context).width;
    if (w < 360) return size * 0.88;
    if (w >= 600) return size * 1.15;
    return size;
  }
}