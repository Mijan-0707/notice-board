import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_board/app/theme/app_colors.dart';
import 'package:notice_board/app/theme/app_spacing.dart';
import 'package:notice_board/features/notices/presentation/providers/notice_state.dart';

class FilterChipsBar extends StatelessWidget {
  const FilterChipsBar({
    super.key,
    required this.selectedFilter,
    required this.unreadCount,
    required this.onSelect,
  });

  final NoticeFilter selectedFilter;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onSelect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: NoticeFilter.values.map((filter) {
        final isSelected = filter == selectedFilter;
        final label = filter.translationKey.tr();
        final showBadge = filter == NoticeFilter.unread && unreadCount > 0;

        return ChoiceChip(
          selected: isSelected,
          showCheckmark: false,
          onSelected: (_) => onSelect(filter),
          labelPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
          backgroundColor: isDark
              ? AppColors.darkSurface
              : AppColors.lightSurface,
          selectedColor: AppColors.primary,
          side: BorderSide(
            color: isSelected
                ? AppColors.primary
                : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
          ),
          label: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: isSelected
                      ? Colors.white
                      : theme.colorScheme.onSurfaceVariant,
                ),
              ),
              if (showBadge) ...[
                const SizedBox(width: AppSpacing.xs),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Colors.white.withValues(alpha: 0.25)
                        : (isDark
                              ? AppColors.darkPrimaryTint
                              : AppColors.primaryTint),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                  ),
                  child: Text(
                    '$unreadCount',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: isSelected ? Colors.white : AppColors.primary,
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      }).toList(),
    );
  }
}
