import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';
import '../app_chips.dart';

class FilterBar extends StatelessWidget {
  final List<String> filters;
  final int selectedIndex;
  final ValueChanged<int>? onSelected;

  const FilterBar({
    super.key,
    required this.filters,
    this.selectedIndex = 0,
    this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(
          filters.length,
          (index) => Padding(
            padding: EdgeInsets.only(
              right: index == filters.length - 1 ? 0 : AppTokens.spacingSm,
            ),
            child: FilterChipWidget(
              label: filters[index],
              selected: index == selectedIndex,
              onTap: onSelected == null ? null : () => onSelected!(index),
            ),
          ),
        ),
      ),
    );
  }
}
