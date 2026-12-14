import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_board/app/theme/app_colors.dart';
import 'package:notice_board/app/theme/app_spacing.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.languageCode,
    required this.onTap,
    required this.onSwipeToggle,
    required this.onAttachmentTap,
  });

  final Notice notice;
  final bool isExpanded;
  final String languageCode;
  final VoidCallback onTap;
  final VoidCallback onSwipeToggle;
  final VoidCallback onAttachmentTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUnread = !notice.isRead;

    final cardColor = isUnread
        ? (isDark ? AppColors.darkSurface : AppColors.lightSurface)
        : (isDark ? AppColors.darkReadSurface : AppColors.lightReadSurface);

    final borderColor = isUnread
        ? (isDark ? AppColors.darkUnreadBorder : AppColors.lightUnreadBorder)
        : (isDark ? AppColors.darkBorder : AppColors.lightBorder);

    final titleColor = isUnread
        ? theme.colorScheme.onSurface
        : theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.8);

    final subtitleColor = isUnread
        ? theme.colorScheme.onSurfaceVariant
        : theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.65);

    return Dismissible(
      key: ValueKey('dismiss_${notice.id}'),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) async {
        onSwipeToggle();
        return false;
      },
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
        decoration: BoxDecoration(
          color: isUnread
              ? AppColors.primary.withValues(alpha: 0.14)
              : theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isUnread
                  ? Icons.mark_email_read_outlined
                  : Icons.mark_email_unread_outlined,
              size: 18,
              color: isUnread
                  ? AppColors.primary
                  : theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: AppSpacing.xs),
            Text(
              isUnread ? 'swipe_mark_read'.tr() : 'swipe_mark_unread'.tr(),
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isUnread
                    ? AppColors.primary
                    : theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: borderColor, width: isUnread ? 1.3 : 1.0),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _CategoryIconBadge(
                        category: notice.category,
                        isUnread: isUnread,
                        isDark: isDark,
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                if (isUnread) ...[
                                  Container(
                                    width: 8,
                                    height: 8,
                                    margin: const EdgeInsets.only(
                                      right: AppSpacing.xs + 2,
                                    ),
                                    decoration: const BoxDecoration(
                                      color: AppColors.primary,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ],
                                Expanded(
                                  child: Text(
                                    notice.localizedTitle(languageCode),
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: isUnread
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                      color: titleColor,
                                      height: 1.3,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              '${notice.publishedAt} · ${notice.category.translationKey.tr()}',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: subtitleColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      if (isUnread)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.sm,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.darkPrimaryTint
                                : AppColors.primaryTint,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusPill,
                            ),
                          ),
                          child: Text(
                            'badge_new'.tr(),
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                            ),
                          ),
                        )
                      else
                        Icon(
                          isExpanded
                              ? Icons.keyboard_arrow_up_rounded
                              : Icons.keyboard_arrow_down_rounded,
                          size: 20,
                          color: subtitleColor,
                        ),
                    ],
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeInOut,
                    alignment: Alignment.topLeft,
                    child: isExpanded
                        ? Padding(
                            padding: const EdgeInsets.only(top: AppSpacing.md),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Divider(
                                  height: 1,
                                  color: isDark
                                      ? AppColors.darkBorder
                                      : AppColors.lightBorder,
                                ),
                                const SizedBox(height: AppSpacing.md),
                                Text(
                                  notice.localizedBody(languageCode),
                                  style: TextStyle(
                                    fontSize: 14,
                                    height: 1.5,
                                    color: theme.colorScheme.onSurface
                                        .withValues(alpha: 0.9),
                                  ),
                                ),
                                if (notice.hasAttachment) ...[
                                  const SizedBox(height: AppSpacing.md),
                                  ActionChip(
                                    onPressed: onAttachmentTap,
                                    avatar: const Icon(
                                      Icons.attach_file_rounded,
                                      size: 16,
                                      color: AppColors.primary,
                                    ),
                                    label: Text(
                                      notice.localizedAttachmentLabel(
                                        languageCode,
                                      ),
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                    backgroundColor: isDark
                                        ? AppColors.darkPrimaryTint
                                        : AppColors.primaryTint,
                                    side: BorderSide.none,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        AppSpacing.radiusPill,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryIconBadge extends StatelessWidget {
  const _CategoryIconBadge({
    required this.category,
    required this.isUnread,
    required this.isDark,
  });

  final NoticeCategory category;
  final bool isUnread;
  final bool isDark;

  IconData get _icon {
    switch (category) {
      case NoticeCategory.exams:
        return Icons.assignment_outlined;
      case NoticeCategory.classes:
        return Icons.videocam_outlined;
      case NoticeCategory.general:
        return Icons.campaign_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = isUnread
        ? (isDark ? AppColors.darkPrimaryTint : AppColors.primaryTint)
        : (isDark
              ? AppColors.darkBorder.withValues(alpha: 0.5)
              : AppColors.lightBorder.withValues(alpha: 0.55));

    final iconColor = isUnread
        ? AppColors.primary
        : (isDark ? AppColors.darkTextMuted : AppColors.lightTextMuted);

    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      ),
      child: Icon(_icon, size: 22, color: iconColor),
    );
  }
}
