import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';

class IconBadge extends StatelessWidget {
  final IconData icon;
  final String? label;
  final Color? badgeColor;
  final Color? iconColor;
  final double iconSize;
  final EdgeInsetsGeometry badgePadding;

  const IconBadge({
    super.key,
    required this.icon,
    this.label,
    this.badgeColor,
    this.iconColor,
    this.iconSize = AppTokens.iconMd,
    this.badgePadding = const EdgeInsets.symmetric(
      horizontal: AppTokens.spacingXs,
      vertical: AppTokens.badgePaddingV,
    ),
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return badges.Badge(
      showBadge: label != null && label!.isNotEmpty,
      badgeStyle: badges.BadgeStyle(
        badgeColor: badgeColor ?? AppTokens.badgeBg(theme),
        padding: badgePadding,
      ),
      badgeContent: Text(
        label ?? '',
        style: AppTokens.labelSmall(theme).copyWith(
          color: AppTokens.badgeFg(theme),
        ),
      ),
      child: Icon(
        icon,
        color: iconColor ?? AppTokens.onSurface(theme),
        size: iconSize,
      ),
    );
  }
}
