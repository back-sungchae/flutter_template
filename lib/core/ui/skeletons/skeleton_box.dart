import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

class SkeletonBox extends StatelessWidget {
  final double width;
  final double height;
  final BorderRadius borderRadius;

  const SkeletonBox({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius =
        const BorderRadius.all(Radius.circular(AppTokens.radiusSm)),
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = AppTokens.surfaceMuted(theme);

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: borderRadius,
      ),
    );
  }
}
