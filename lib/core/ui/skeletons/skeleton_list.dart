import 'package:flutter/material.dart';

import 'skeleton_card.dart';
import '../theme/app_tokens.dart';

class SkeletonList extends StatelessWidget {
  final int count;
  final double spacing;

  const SkeletonList({
    super.key,
    this.count = 3,
    this.spacing = AppTokens.spacingMd,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        count,
        (index) => Padding(
          padding: EdgeInsets.only(bottom: index == count - 1 ? 0 : spacing),
          child: const SkeletonCard(),
        ),
      ),
    );
  }
}
