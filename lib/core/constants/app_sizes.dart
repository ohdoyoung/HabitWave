import 'package:flutter/material.dart';

/// 앱에서 사용하는 크기 상수들
class AppSizes {
  // Spacing
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;

  // Border radius
  static const double radiusXs = 4.0;
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;
  static const double radiusFull = 999.0;

  // Icon sizes
  static const double iconXs = 16.0;
  static const double iconSm = 20.0;
  static const double iconMd = 24.0;
  static const double iconLg = 32.0;
  static const double iconXl = 48.0;

  // Button sizes
  static const double buttonHeight = 48.0;
  static const double buttonHeightSm = 36.0;
  static const double buttonHeightLg = 56.0;

  // Input sizes
  static const double inputHeight = 48.0;
  static const double inputHeightSm = 40.0;

  // Card sizes
  static const double cardRadius = 12.0;
  static const double cardElevation = 2.0;

  // Image sizes
  static const double avatarSize = 40.0;
  static const double avatarSizeSm = 32.0;
  static const double avatarSizeLg = 56.0;
  static const double avatarSizeXl = 80.0;

  // Thumbnail sizes
  static const double thumbnailSize = 80.0;
  static const double thumbnailSizeSm = 60.0;
  static const double thumbnailSizeLg = 120.0;

  // Screen padding
  static const EdgeInsets screenPadding = EdgeInsets.all(md);
  static const EdgeInsets screenPaddingHorizontal = EdgeInsets.symmetric(
    horizontal: md,
  );
  static const EdgeInsets screenPaddingVertical = EdgeInsets.symmetric(
    vertical: md,
  );

  // List item spacing
  static const EdgeInsets listItemPadding = EdgeInsets.symmetric(
    horizontal: md,
    vertical: sm,
  );

  // Bottom sheet padding
  static const EdgeInsets bottomSheetPadding = EdgeInsets.all(lg);

  // App bar height
  static const double appBarHeight = 56.0;
  static const double appBarHeightLarge = 80.0;

  // Bottom navigation height
  static const double bottomNavHeight = 80.0;

  // Floating action button size
  static const double fabSize = 56.0;
  static const double fabSizeSmall = 40.0;

  // Divider thickness
  static const double dividerThickness = 1.0;
  static const double dividerThicknessThick = 2.0;

  // Progress indicator sizes
  static const double progressIndicatorSize = 24.0;
  static const double progressIndicatorSizeLarge = 48.0;

  // Badge sizes
  static const double badgeSize = 20.0;
  static const double badgeSizeSmall = 16.0;

  // Wave card dimensions
  static const double waveCardHeight = 120.0;
  static const double waveCardWidth = 160.0;

  // Habit card dimensions
  static const double habitCardHeight = 100.0;

  // Checkin card dimensions
  static const double checkinCardMinHeight = 140.0;
  static const double checkinImageHeight = 200.0;

  // Leaderboard item height
  static const double leaderboardItemHeight = 64.0;

  // Profile header height
  static const double profileHeaderHeight = 200.0;

  // Onboarding page height
  static const double onboardingImageHeight = 300.0;
}
