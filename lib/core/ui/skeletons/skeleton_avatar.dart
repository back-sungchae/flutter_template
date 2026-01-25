import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

class SkeletonAvatar extends StatelessWidget {
  final double size;

  const SkeletonAvatar({super.key, this.size = AppTokens.avatarMd});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = AppTokens.surfaceMuted(theme);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}
