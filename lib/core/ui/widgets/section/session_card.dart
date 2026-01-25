import 'package:flutter/material.dart';

import '../../theme/app_tokens.dart';

class SessionCard extends StatelessWidget {
  final String? headerTitle;
  final String? headerActionText;
  final VoidCallback? onHeaderActionTap;
  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  const SessionCard({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    this.headerTitle,
    this.headerActionText,
    this.onHeaderActionTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: AppTokens.surface(theme),
      borderRadius: BorderRadius.circular(AppTokens.radiusMd),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(AppTokens.spacingMd),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppTokens.radiusMd),
            border: Border.all(color: AppTokens.border(theme)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (headerTitle != null) ...[
                _buildHeader(theme),
                const SizedBox(height: AppTokens.spacingSm),
              ],
              Row(
                children: [
                  if (leading != null) ...[
                    leading!,
                    const SizedBox(width: AppTokens.spacingMd),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: AppTokens.titleSmall(theme),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (subtitle != null) ...[
                          const SizedBox(height: AppTokens.spacingXs),
                          Text(
                            subtitle!,
                            style: AppTokens.bodySmall(theme),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (trailing != null) ...[
                    const SizedBox(width: AppTokens.spacingMd),
                    trailing!,
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme) {
    return Row(
      children: [
        Expanded(
          child: Text(
            headerTitle!,
            style: AppTokens.titleSmall(theme),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (headerActionText != null)
          TextButton(
            onPressed: onHeaderActionTap,
            child: Text(headerActionText!),
          ),
      ],
    );
  }
}
