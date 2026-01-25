import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

enum AppButtonVariant { filled, outlined, text }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final AppButtonVariant variant;
  final IconData? icon;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.variant = AppButtonVariant.filled,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final buttonChild = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: AppTokens.iconSm),
          const SizedBox(width: AppTokens.spacingXs),
        ],
        Text(label),
      ],
    );

    if (isLoading) {
      return SizedBox(
        height: AppTokens.buttonHeight,
        child: Center(
          child: SizedBox(
            height: AppTokens.loaderSize,
            width: AppTokens.loaderSize,
            child: CircularProgressIndicator(
              strokeWidth: AppTokens.loaderStroke,
              color: AppTokens.badgeFg(Theme.of(context)),
            ),
          ),
        ),
      );
    }

    switch (variant) {
      case AppButtonVariant.outlined:
        return OutlinedButton(onPressed: onPressed, child: buttonChild);
      case AppButtonVariant.text:
        return TextButton(onPressed: onPressed, child: buttonChild);
      case AppButtonVariant.filled:
        return ElevatedButton(onPressed: onPressed, child: buttonChild);
    }
  }
}
