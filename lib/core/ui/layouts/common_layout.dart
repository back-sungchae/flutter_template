import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

class CommonLayout extends StatelessWidget {
  final Widget? appBarTitle;
  final List<Widget> appBarActions;
  final List<Tab>? tabs;
  final TabController? tabController;
  final bool centerTitle;
  final List<Widget> sections;
  final EdgeInsetsGeometry padding;
  final ScrollController? scrollController;
  final VoidCallback? onLoadMore;
  final bool hasMore;
  final bool isLoadingMore;
  final double loadMoreOffset;
  final Widget? loadMoreIndicator;

  const CommonLayout({
    super.key,
    this.appBarTitle,
    this.appBarActions = const [],
    this.tabs,
    this.tabController,
    this.centerTitle = false,
    this.sections = const [],
    this.padding = const EdgeInsets.symmetric(
      horizontal: AppTokens.spacingLg,
      vertical: AppTokens.spacingMd,
    ),
    this.scrollController,
    this.onLoadMore,
    this.hasMore = false,
    this.isLoadingMore = false,
    this.loadMoreOffset = AppTokens.loadMoreOffset,
    this.loadMoreIndicator,
  });

  bool _shouldLoadMore(ScrollNotification notification) {
    if (onLoadMore == null || !hasMore || isLoadingMore) {
      return false;
    }
    final metrics = notification.metrics;
    if (!metrics.hasPixels || metrics.maxScrollExtent == 0) {
      return false;
    }
    return metrics.pixels >= metrics.maxScrollExtent - loadMoreOffset;
  }

  @override
  Widget build(BuildContext context) {
    final body = NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (_shouldLoadMore(notification)) {
          onLoadMore?.call();
        }
        return false;
      },
      child: CustomScrollView(
        controller: scrollController,
        slivers: [
          SliverPadding(
            padding: padding,
            sliver: SliverList(
              delegate: SliverChildListDelegate(sections),
            ),
          ),
          if (isLoadingMore)
            SliverToBoxAdapter(
              child: Padding(
                padding:
                    const EdgeInsets.only(bottom: AppTokens.spacingXl),
                child: Center(
                  child: loadMoreIndicator ??
                      const CircularProgressIndicator(),
                ),
              ),
            ),
        ],
      ),
    );

    if (tabs == null || tabs!.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: appBarTitle,
          actions: appBarActions,
          centerTitle: centerTitle,
        ),
        body: body,
      );
    }

    return DefaultTabController(
      length: tabs!.length,
      child: Scaffold(
        appBar: AppBar(
          title: appBarTitle,
          actions: appBarActions,
          centerTitle: centerTitle,
          bottom: TabBar(
            controller: tabController,
            tabs: tabs!,
          ),
        ),
        body: body,
      ),
    );
  }
}
