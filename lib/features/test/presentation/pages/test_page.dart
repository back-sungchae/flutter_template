import 'package:flutter/material.dart';

import '../../../../core/ui/layouts/common_layout.dart';
import '../../../../core/ui/widgets/badge/icon_badge.dart';
import '../../../../core/ui/widgets/list_item_tile.dart';
import '../../../../core/ui/widgets/loading_empty.dart';
import '../../../../core/ui/widgets/app_button.dart';
import '../../../../core/ui/widgets/app_chips.dart';
import '../../../../core/ui/widgets/alerts/app_bottom_sheet.dart';
import '../../../../core/ui/widgets/alerts/app_snackbar.dart';
import '../../../../core/ui/widgets/avatar_widget.dart';
import '../../../../core/ui/widgets/card_container.dart';
import '../../../../core/ui/theme/app_tokens.dart';
import '../../../../core/ui/widgets/section/section_box.dart';
import '../../../../core/ui/widgets/section/session_card.dart';
import '../../../../core/ui/widgets/section/section_list.dart';
import '../../../../core/ui/widgets/badge/text_badge.dart';
import '../../../../core/ui/skeletons/skeleton_list.dart';
import '../../../../core/ui/skeletons/skeleton_text.dart';
import '../../../../core/ui/widgets/app_bar/app_search_bar.dart';
import '../../../../core/ui/widgets/app_bar/filter_bar.dart';
import '../../../../core/ui/widgets/list/paged_list_view.dart';

class TestPage extends StatefulWidget {
  const TestPage({super.key});

  @override
  State<TestPage> createState() => _TestPageState();
}

class _TestPageState extends State<TestPage> {
  final List<int> _items = List.generate(6, (index) => index + 1);
  bool _isLoading = false;
  bool _hasMore = true;
  bool _isError = false;

  Future<void> _loadMore() async {
    if (_isLoading || !_hasMore || _isError) return;
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 700));

    setState(() {
      final nextStart = _items.length + 1;
      _items.addAll(List.generate(3, (index) => nextStart + index));
      _isLoading = false;
      if (_items.length >= 12) {
        _hasMore = false;
      }
    });
  }

  void _toggleError() {
    setState(() => _isError = !_isError);
  }

  @override
  Widget build(BuildContext context) {
    return CommonLayout(
      appBarTitle: const Text('UI Test'),
      sections: [
        SectionBox(
          title: 'Badges',
          actionText: 'More',
          onActionTap: () {},
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Row(
                children: [
                  IconBadge(
                    icon: Icons.notifications_outlined,
                    label: '3',
                  ),
                  SizedBox(width: AppTokens.spacingLg),
                  IconBadge(
                    icon: Icons.mail_outline,
                    label: '99+',
                  ),
                ],
              ),
              SizedBox(height: AppTokens.spacingMd),
              Row(
                children: [
                  TextBadge(text: 'Inbox', label: '5'),
                  SizedBox(width: AppTokens.spacingLg),
                  TextBadge(text: 'Orders', label: 'NEW'),
                ],
              ),
            ],
          ),
        ),
        SectionBox(
          title: 'Buttons',
          child: Wrap(
            spacing: AppTokens.spacingMd,
            runSpacing: AppTokens.spacingMd,
            children: [
              AppButton(label: 'Primary', onPressed: () {}),
              AppButton(
                label: 'Outlined',
                variant: AppButtonVariant.outlined,
                onPressed: () {},
              ),
              AppButton(
                label: 'Text',
                variant: AppButtonVariant.text,
                onPressed: () {},
              ),
              const AppButton(label: 'Loading', isLoading: true),
            ],
          ),
        ),
        SectionBox(
          title: 'Search / Filter',
          child: Column(
            children: [
              const AppSearchBar(),
              const SizedBox(height: AppTokens.spacingMd),
              FilterBar(
                filters: const ['All', 'Today', 'Week', 'Month'],
                selectedIndex: 0,
                onSelected: (_) {},
              ),
            ],
          ),
        ),
        SectionBox(
          title: 'Paged List',
          actionText: _isError ? 'Clear Error' : 'Simulate Error',
          onActionTap: _toggleError,
          child: PagedListView(
            height: AppTokens.pagedListHeight,
            itemsPerPage: 3,
            items: _items
                .map(
                  (value) => SessionCard(
                    title: 'Item $value',
                    subtitle: 'Page item',
                    trailing: const Icon(Icons.chevron_right),
                  ),
                )
                .toList(),
            isLoading: _isLoading,
            hasMore: _hasMore,
            isError: _isError,
            onLoadMore: _loadMore,
            onRetry: _loadMore,
          ),
        ),
        SectionBox(
          title: 'Chips',
          child: Wrap(
            spacing: AppTokens.spacingSm,
            runSpacing: AppTokens.spacingSm,
            children: const [
              StatusChip(label: 'NEW'),
              StatusChip(label: 'ACTIVE'),
              FilterChipWidget(label: 'Today', selected: true),
              FilterChipWidget(label: 'Week'),
            ],
          ),
        ),
        SectionBox(
          title: 'List Items',
          child: Column(
            children: const [
              ListItemTile(
                title: 'Daily Summary',
                subtitle: '4 tasks remaining',
                trailing: Icon(Icons.chevron_right),
              ),
              Divider(height: AppTokens.borderThin),
              ListItemTile(
                title: 'Notifications',
                subtitle: '2 unread',
                trailing: Icon(Icons.chevron_right),
              ),
            ],
          ),
        ),
        SectionBox(
          title: 'Avatar + Card',
          child: CardContainer(
            child: Row(
              children: const [
                AvatarCircle(initials: 'HS', size: AppTokens.avatarLg),
                SizedBox(width: AppTokens.spacingMd),
                Expanded(
                  child: Text('Hello, Hongseongchae'),
                ),
                Icon(Icons.chevron_right),
              ],
            ),
          ),
        ),
        SectionBox(
          title: 'SnackBar / Sheet',
          child: Row(
            children: [
              AppButton(
                label: 'Toast',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    appSnackBar(
                      message: 'Saved',
                      type: AppSnackBarType.success,
                    ),
                  );
                },
              ),
              const SizedBox(width: AppTokens.spacingMd),
              AppButton(
                label: 'Sheet',
                variant: AppButtonVariant.outlined,
                onPressed: () {
                  showAppBottomSheet(
                    context: context,
                    sheet: AppBottomSheet(
                      title: 'Options',
                      child: const Text('Bottom sheet content'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('Close'),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        SectionBox(
          title: 'Loading / Empty',
          child: Column(
            children: const [
              SizedBox(
                height: AppTokens.listItemHeight,
                child: LoadingView(message: 'Loading...'),
              ),
              SizedBox(height: AppTokens.spacingLg),
              EmptyState(
                title: 'No items',
                description: 'Try adding a new item',
              ),
            ],
          ),
        ),
        const SectionBox(
          title: 'Skeletons',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SkeletonText(width: AppTokens.demoSkeletonWidth),
              SizedBox(height: AppTokens.spacingMd),
              SkeletonList(count: 2),
            ],
          ),
        ),
        SectionBox(
          title: 'Horizontal Section',
          child: SectionList(
            title: 'Quick Picks',
            actionText: 'All',
            onActionTap: () {},
            items: const [
              SizedBox(
                width: AppTokens.demoCardWidth,
                child: SessionCard(
                  title: 'Focus',
                  subtitle: '25 min',
                ),
              ),
              SizedBox(
                width: AppTokens.demoCardWidth,
                child: SessionCard(
                  title: 'Break',
                  subtitle: '5 min',
                ),
              ),
              SizedBox(
                width: AppTokens.demoCardWidth,
                child: SessionCard(
                  title: 'Review',
                  subtitle: '10 min',
                ),
              ),
            ],
          ),
        ),
        SectionBox(
          title: 'Session Cards',
          actionText: 'All',
          onActionTap: () {},
          child: Column(
            children: const [
              SessionCard(
                headerTitle: 'Today',
                headerActionText: 'Detail',
                title: 'Morning Routine',
                subtitle: 'Stretch 10 min',
                trailing: Icon(Icons.chevron_right),
              ),
              SizedBox(height: AppTokens.spacingMd),
              SessionCard(
                headerTitle: 'Upcoming',
                headerActionText: 'Detail',
                title: 'Focus Session',
                subtitle: 'Deep work 45 min',
                trailing: Icon(Icons.chevron_right),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
