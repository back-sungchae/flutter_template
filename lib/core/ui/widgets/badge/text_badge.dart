import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';

class TextBadge extends StatelessWidget {
  final String text;
  final String? label;
  final Color? badgeColor;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry badgePadding;

  const TextBadge({
    super.key,
    required this.text,
    this.label,
    this.badgeColor,
    this.textStyle,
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
      child: Text(
        text,
        style: textStyle ?? AppTokens.body(theme),
      ),
    );
  }
}
