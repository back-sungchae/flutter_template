import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';

class AppBottomSheet extends StatelessWidget {
  final String title;
  final Widget child;
  final List<Widget> actions;

  const AppBottomSheet({
    super.key,
    required this.title,
    required this.child,
    this.actions = const [],
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppTokens.spacingLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTokens.title(theme)),
            const SizedBox(height: AppTokens.spacingMd),
            child,
            if (actions.isNotEmpty) ...[
              const SizedBox(height: AppTokens.spacingLg),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: actions,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

Future<T?> showAppBottomSheet<T>({
  required BuildContext context,
  required AppBottomSheet sheet,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius:
          BorderRadius.vertical(top: Radius.circular(AppTokens.radiusLg)),
    ),
    builder: (_) => sheet,
  );
}
