import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

class AvatarCircle extends StatelessWidget {
  final String? imageUrl;
  final String? initials;
  final double size;
  final Color? backgroundColor;

  const AvatarCircle({
    super.key,
    this.imageUrl,
    this.initials,
    this.size = AppTokens.avatarMd,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bg = backgroundColor ?? theme.colorScheme.primaryContainer;
    final fg = theme.colorScheme.onPrimaryContainer;

    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return CircleAvatar(
        radius: size / 2,
        backgroundImage: NetworkImage(imageUrl!),
      );
    }

    return CircleAvatar(
      radius: size / 2,
      backgroundColor: bg,
      child: Text(
        (initials ?? '').isEmpty ? '?' : initials!,
        style: AppTokens.titleSmall(theme).copyWith(color: fg),
      ),
    );
  }
}
