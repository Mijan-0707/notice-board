import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_board/app/theme/app_spacing.dart';
import 'package:notice_board/app/theme/theme_mode_provider.dart';
import 'package:notice_board/features/notices/presentation/providers/notice_notifier.dart';

class DebugControlsSheet extends ConsumerWidget {
  const DebugControlsSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final noticeState = ref.watch(noticeProvider);
    final notifier = ref.read(noticeProvider.notifier);
    final themeMode = ref.watch(appThemeModeProvider);
    final isDark = themeMode == ThemeMode.dark;
    final languageCode = context.locale.languageCode;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.md,
          AppSpacing.xl,
          AppSpacing.xl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                margin: const EdgeInsets.only(bottom: AppSpacing.lg),
                decoration: BoxDecoration(
                  color: theme.colorScheme.outline,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                ),
              ),
            ),
            Text(
              'debug_title'.tr(),
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: AppSpacing.md),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text('debug_fail_next_load'.tr()),
              subtitle: Text('debug_fail_next_load_desc'.tr()),
              value: noticeState.failNextLoad,
              onChanged: notifier.setFailNextLoad,
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text('debug_fail_next_save'.tr()),
              subtitle: Text('debug_fail_next_save_desc'.tr()),
              value: noticeState.failNextSave,
              onChanged: notifier.setFailNextSave,
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text('debug_empty_response'.tr()),
              subtitle: Text('debug_empty_response_desc'.tr()),
              value: noticeState.simulateEmpty,
              onChanged: notifier.setSimulateEmpty,
            ),
            const Divider(height: AppSpacing.xl),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'debug_language'.tr(),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'en', label: Text('English')),
                    ButtonSegment(value: 'bn', label: Text('বাংলা')),
                  ],
                  selected: {languageCode},
                  onSelectionChanged: (values) {
                    final code = values.first;
                    context.setLocale(Locale(code));
                  },
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'debug_theme'.tr(),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                SegmentedButton<bool>(
                  segments: [
                    ButtonSegment(
                      value: false,
                      label: Text('debug_theme_light'.tr()),
                    ),
                    ButtonSegment(
                      value: true,
                      label: Text('debug_theme_dark'.tr()),
                    ),
                  ],
                  selected: {isDark},
                  onSelectionChanged: (values) => ref
                      .read(appThemeModeProvider.notifier)
                      .setDark(values.first),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      notifier.resetReadStates();
                    },
                    child: Text('debug_reset_read'.tr()),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: FilledButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      notifier.loadNotices();
                    },
                    child: Text('debug_reload'.tr()),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
