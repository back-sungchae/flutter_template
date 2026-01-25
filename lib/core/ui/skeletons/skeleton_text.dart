import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';
import 'skeleton_box.dart';

class SkeletonText extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;

  const SkeletonText({
    super.key,
    required this.width,
    this.height = AppTokens.skeletonTextHeight,
    this.borderRadius = AppTokens.radiusXs,
  });

  @override
  Widget build(BuildContext context) {
    return SkeletonBox(
      width: width,
      height: height,
      borderRadius: BorderRadius.circular(borderRadius),
    );
  }
}
