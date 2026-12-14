import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_board/app/theme/app_colors.dart';
import 'package:notice_board/app/theme/app_spacing.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/presentation/providers/notice_notifier.dart';
import 'package:notice_board/features/notices/presentation/providers/notice_state.dart';
import 'package:notice_board/features/notices/presentation/widgets/debug_controls_sheet.dart';
import 'package:notice_board/features/notices/presentation/widgets/filter_chips_bar.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_empty_view.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_error_view.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_skeleton_list.dart';

class NoticesPage extends ConsumerWidget {
  const NoticesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final state = ref.watch(noticeProvider);
    final notifier = ref.read(noticeProvider.notifier);
    final languageCode = context.locale.languageCode;

    ref.listen<NoticeSnackbarEvent?>(
      noticeProvider.select((s) => s.snackbarEvent),
      (_, event) {
        if (event == null) return;
        final messenger = ScaffoldMessenger.of(context);
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(event.messageKey.tr()),
              duration: Duration(
                seconds: event.type == NoticeSnackbarType.retry ? 4 : 3,
              ),
              action: SnackBarAction(
                label: event.type == NoticeSnackbarType.retry
                    ? 'retry_upper'.tr()
                    : 'undo'.tr(),
                onPressed: event.onAction,
              ),
            ),
          );
        notifier.clearSnackbar();
      },
    );

    final markAllEnabled = state.hasUnread && !state.isMarkingAll;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: AppSpacing.lg,
        title: Text(
          'notices_title'.tr(),
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.4,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'debug_title'.tr(),
            icon: Icon(
              Icons.tune_rounded,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            onPressed: () => _openDebugSheet(context),
          ),
          TextButton(
            onPressed: markAllEnabled ? notifier.markAllAsRead : null,
            child: Text(
              'mark_all_read'.tr(),
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: markAllEnabled
                    ? AppColors.primary
                    : theme.colorScheme.onSurfaceVariant.withValues(
                        alpha: 0.45,
                      ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.xs,
              AppSpacing.lg,
              AppSpacing.md,
            ),
            child: FilterChipsBar(
              selectedFilter: state.selectedFilter,
              unreadCount: state.unreadCount,
              onSelect: notifier.setFilter,
            ),
          ),
          Expanded(
            child: switch (state.status) {
              NoticeViewStatus.loading => const NoticeSkeletonList(),
              NoticeViewStatus.error => NoticeErrorView(
                onRetry: () => notifier.loadNotices(),
              ),
              NoticeViewStatus.empty => RefreshIndicator(
                color: AppColors.primary,
                onRefresh: notifier.refreshNotices,
                child: LayoutBuilder(
                  builder: (context, constraints) => SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: SizedBox(
                      height: constraints.maxHeight,
                      child: NoticeEmptyView(
                        title: 'empty_all_title'.tr(),
                        subtitle: 'empty_all_subtitle'.tr(),
                      ),
                    ),
                  ),
                ),
              ),
              NoticeViewStatus.loaded => _buildLoadedList(
                context: context,
                state: state,
                notifier: notifier,
                languageCode: languageCode,
              ),
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLoadedList({
    required BuildContext context,
    required NoticeState state,
    required NoticeNotifier notifier,
    required String languageCode,
  }) {
    final items = state.filteredNotices;
    if (items.isEmpty) {
      final isUnreadFilter = state.selectedFilter == NoticeFilter.unread;
      return RefreshIndicator(
        color: AppColors.primary,
        onRefresh: notifier.refreshNotices,
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: SizedBox(
              height: constraints.maxHeight,
              child: NoticeEmptyView(
                icon: isUnreadFilter
                    ? Icons.done_all_rounded
                    : Icons.campaign_outlined,
                title: isUnreadFilter
                    ? 'empty_unread_title'.tr()
                    : 'empty_category_title'.tr(),
                subtitle: isUnreadFilter
                    ? 'empty_unread_subtitle'.tr()
                    : 'empty_category_subtitle'.tr(),
              ),
            ),
          ),
        ),
      );
    }

    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: notifier.refreshNotices,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.xs,
          AppSpacing.lg,
          AppSpacing.xxl,
        ),
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
        itemBuilder: (context, index) {
          final notice = items[index];
          return NoticeCard(
            notice: notice,
            isExpanded: state.isExpanded(notice.id),
            languageCode: languageCode,
            onTap: () => notifier.onNoticeTapped(notice),
            onSwipeToggle: () => notifier.toggleReadBySwipe(notice),
            onAttachmentTap: () =>
                _showAttachmentSnackBar(context, notice, languageCode),
          );
        },
      ),
    );
  }

  void _showAttachmentSnackBar(
    BuildContext context,
    Notice notice,
    String languageCode,
  ) {
    final label = notice.localizedAttachmentLabel(languageCode);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('attachment_opened'.tr(namedArgs: {'label': label})),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  void _openDebugSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusLg),
        ),
      ),
      builder: (_) => const DebugControlsSheet(),
    );
  }
}
