/// Centralized dimension & spacing constants.
/// Eliminates magic numbers throughout the app.
abstract final class AppValues {
  // ─── Spacing ───────────────────────────────────────────────────
  static const double spaceXXS = 2.0;
  static const double spaceXS = 4.0;
  static const double spaceSM = 8.0;
  static const double spaceMD = 12.0;
  static const double space = 16.0;
  static const double spaceLG = 20.0;
  static const double spaceXL = 24.0;
  static const double spaceXXL = 32.0;
  static const double spaceXXXL = 40.0;
  static const double spaceHuge = 48.0;

  // ─── Border Radius ─────────────────────────────────────────────
  static const double radiusSM = 8.0;
  static const double radiusMD = 12.0;
  static const double radiusLG = 16.0;
  static const double radiusXL = 20.0;
  static const double radiusXXL = 24.0;
  static const double radiusRound = 28.0;
  static const double radiusFull = 100.0;

  // ─── Elevation ─────────────────────────────────────────────────
  static const double elevationNone = 0.0;
  static const double elevationSM = 2.0;
  static const double elevationMD = 4.0;
  static const double elevationLG = 8.0;

  // ─── Icon Sizes ────────────────────────────────────────────────
  static const double iconSM = 16.0;
  static const double iconMD = 20.0;
  static const double icon = 24.0;
  static const double iconLG = 28.0;
  static const double iconXL = 32.0;
  static const double iconXXL = 48.0;

  // ─── Component Sizes ───────────────────────────────────────────
  static const double buttonHeight = 52.0;
  static const double inputHeight = 52.0;
  static const double bottomNavHeight = 72.0;
  static const double avatarSizeSM = 40.0;
  static const double avatarSizeMD = 56.0;
  static const double avatarSizeLG = 80.0;
  static const double cardMinHeight = 120.0;
  static const double chartSize = 200.0;

  // ─── Animation Durations ───────────────────────────────────────
  static const int animFast = 200;
  static const int animNormal = 300;
  static const int animSlow = 500;

  // ─── Layout ────────────────────────────────────────────────────
  static const double maxContentWidth = 600.0;
  static const int crossAxisCountGrid = 4;
  static const double keypadAspectRatio = 1.5;
}
