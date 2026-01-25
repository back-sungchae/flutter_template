import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

class CardContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;

  const CardContainer({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppTokens.spacingLg),
    this.margin = const EdgeInsets.only(bottom: AppTokens.spacingLg),
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: padding,
      margin: margin,
      decoration: BoxDecoration(
        color: AppTokens.surface(theme),
        borderRadius: BorderRadius.circular(AppTokens.radiusLg),
        border: Border.all(color: AppTokens.border(theme)),
      ),
      child: child,
    );
  }
}
