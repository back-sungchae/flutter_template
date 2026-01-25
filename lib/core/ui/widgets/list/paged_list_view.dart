import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';

class PagedListView extends StatelessWidget {
  final List<Widget> items;
  final int itemsPerPage;
  final double height;
  final double itemSpacing;
  final EdgeInsetsGeometry pagePadding;
  final bool isLoading;
  final bool hasMore;
  final bool isError;
  final VoidCallback? onLoadMore;
  final VoidCallback? onRetry;
  final PageController? controller;

  const PagedListView({
    super.key,
    required this.items,
    required this.height,
    this.itemsPerPage = 3,
    this.itemSpacing = AppTokens.spacingMd,
    this.pagePadding = const EdgeInsets.symmetric(horizontal: AppTokens.spacingLg),
    this.isLoading = false,
    this.hasMore = false,
    this.isError = false,
    this.onLoadMore,
    this.onRetry,
    this.controller,
  });

  int _pageCount(int itemCount) {
    if (itemCount == 0) return 1;
    return (itemCount / itemsPerPage).ceil();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pageCount = _pageCount(items.length);

    if (isError) {
      return SizedBox(
        height: height,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Something went wrong', style: AppTokens.title(theme)),
              const SizedBox(height: AppTokens.spacingSm),
              TextButton(
                onPressed: onRetry,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (items.isEmpty) {
      return SizedBox(
        height: height,
        child: Center(
          child: Text('No items', style: AppTokens.bodySmall(theme)),
        ),
      );
    }

    return SizedBox(
      height: height,
      child: Stack(
        children: [
          PageView.builder(
            controller: controller,
            onPageChanged: (index) {
              final isLast = index >= pageCount - 1;
              if (isLast && hasMore && !isLoading) {
                onLoadMore?.call();
              }
            },
            itemCount: pageCount,
            itemBuilder: (context, pageIndex) {
              final start = pageIndex * itemsPerPage;
              final end = (start + itemsPerPage).clamp(0, items.length);
              final pageItems = items.sublist(start, end);

              return Padding(
                padding: pagePadding,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(
                    pageItems.length,
                    (index) => Padding(
                      padding: EdgeInsets.only(
                        bottom: index == pageItems.length - 1
                            ? 0
                            : itemSpacing,
                      ),
                      child: pageItems[index],
                    ),
                  ),
                ),
              );
            },
          ),
          if (isLoading)
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: AppTokens.spacingSm),
                child: const SizedBox(
                  height: AppTokens.loaderSize,
                  width: AppTokens.loaderSize,
                  child: CircularProgressIndicator(
                    strokeWidth: AppTokens.loaderStroke,
                  ),
                ),
              ),
            ),
          if (!isLoading && !hasMore)
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: AppTokens.spacingSm),
                child: Text('End of list', style: AppTokens.bodySmall(theme)),
              ),
            ),
        ],
      ),
    );
  }
}
