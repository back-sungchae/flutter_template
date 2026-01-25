import 'package:flutter/material.dart';

class AppTokens {
  static const double radiusXs = 6;
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusPill = 999;

  static const double borderThin = 1;

  static const double spacingXs = 6;
  static const double spacingSm = 8;
  static const double spacingSm2 = 10;
  static const double spacingMd = 12;
  static const double spacingLg = 16;
  static const double spacingLg2 = 20;
  static const double spacingXl = 24;

  static const double iconSm = 18;
  static const double iconMd = 24;

  static const double avatarSm = 32;
  static const double avatarMd = 40;
  static const double avatarLg = 44;

  static const double listItemHeight = 120;
  static const double loadMoreOffset = 200;
  static const double pagedListHeight = 280;

  static const double buttonHeight = 40;
  static const double loaderSize = 18;
  static const double loaderStroke = 2;

  static const double badgePaddingV = 2;
  static const double chipPaddingV = 4;

  static const double skeletonTextHeight = 12;
  static const double skeletonImageSize = 48;
  static const double skeletonTextWidthSm = 140;
  static const double skeletonTextWidthLg = 200;

  static const double demoCardWidth = 140;
  static const double demoSkeletonWidth = 180;

  static const Color success = Color(0xFF2E7D32);
  static const Color warning = Color(0xFFEF6C00);
  static const Color error = Color(0xFFD32F2F);

  static Color border(ThemeData theme) => theme.dividerColor;
  static Color surface(ThemeData theme) => theme.colorScheme.surface;
  static Color surfaceMuted(ThemeData theme) =>
      theme.colorScheme.surfaceContainerHighest;
  static Color badgeBg(ThemeData theme) => theme.colorScheme.primary;
  static Color badgeFg(ThemeData theme) => theme.colorScheme.onPrimary;
  static Color onSurface(ThemeData theme) => theme.colorScheme.onSurface;

  static TextStyle title(ThemeData theme) =>
      theme.textTheme.titleMedium ??
      const TextStyle(fontSize: 16, fontWeight: FontWeight.w600);
  static TextStyle titleSmall(ThemeData theme) =>
      theme.textTheme.titleSmall ??
      const TextStyle(fontSize: 14, fontWeight: FontWeight.w600);
  static TextStyle body(ThemeData theme) =>
      theme.textTheme.bodyMedium ?? const TextStyle(fontSize: 14);
  static TextStyle bodySmall(ThemeData theme) =>
      theme.textTheme.bodySmall ?? const TextStyle(fontSize: 12);
  static TextStyle labelSmall(ThemeData theme) =>
      theme.textTheme.labelSmall ??
      const TextStyle(fontSize: 11, fontWeight: FontWeight.w600);
}
