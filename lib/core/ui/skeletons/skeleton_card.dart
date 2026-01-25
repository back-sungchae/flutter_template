import 'package:flutter/material.dart';

import 'skeleton_box.dart';
import 'skeleton_text.dart';
import '../theme/app_tokens.dart';

class SkeletonCard extends StatelessWidget {
  const SkeletonCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTokens.spacingMd),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Row(
        children: const [
          SkeletonBox(
            width: AppTokens.skeletonImageSize,
            height: AppTokens.skeletonImageSize,
          ),
          SizedBox(width: AppTokens.spacingMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonText(width: AppTokens.skeletonTextWidthSm),
                SizedBox(height: AppTokens.spacingSm),
                SkeletonText(width: AppTokens.skeletonTextWidthLg),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
