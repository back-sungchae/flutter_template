import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';

class AppCarousel extends StatefulWidget {
  final List<Widget> items;
  final double height;
  final double viewportFraction;
  final double itemSpacing;
  final ValueChanged<int>? onPageChanged;

  const AppCarousel({
    super.key,
    required this.items,
    required this.height,
    this.viewportFraction = 0.72,
    this.itemSpacing = AppTokens.spacingMd,
    this.onPageChanged,
  });

  @override
  State<AppCarousel> createState() => _AppCarouselState();
}

class _AppCarouselState extends State<AppCarousel> {
  late final PageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PageController(viewportFraction: widget.viewportFraction);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) {
      return const SizedBox.shrink();
    }

    final itemPadding = EdgeInsets.symmetric(
      horizontal: widget.itemSpacing / 2,
    );

    return SizedBox(
      height: widget.height,
      child: PageView.builder(
        controller: _controller,
        padEnds: false,
        onPageChanged: widget.onPageChanged,
        itemCount: widget.items.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: itemPadding,
            child: widget.items[index],
          );
        },
      ),
    );
  }
}
