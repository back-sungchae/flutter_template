import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';
import '../carousel/app_carousel.dart';

class SectionList extends StatelessWidget {
  final String title;
  final String? actionText;
  final VoidCallback? onActionTap;
  final double itemSpacing;
  final double viewportFraction;
  final List<Widget> items;

  const SectionList({
    super.key,
    required this.title,
    this.actionText,
    this.onActionTap,
    this.items = const [],
    this.itemSpacing = AppTokens.spacingMd,
    this.viewportFraction = 0.72,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: AppTokens.title(theme),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (actionText != null)
              TextButton(
                onPressed: onActionTap,
                child: Text(actionText!),
              ),
          ],
        ),
        const SizedBox(height: AppTokens.spacingSm),
        AppCarousel(
          items: items,
          height: AppTokens.listItemHeight,
          itemSpacing: itemSpacing,
          viewportFraction: viewportFraction,
        ),
      ],
    );
  }
}
