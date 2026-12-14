import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/app/theme/app_theme.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_board/features/notices/presentation/pages/notices_page.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_skeleton_list.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _TestNoticeRepository implements NoticeRepository {
  List<Notice> data = [
    const Notice(
      id: 'n_001',
      category: NoticeCategory.classes,
      titleEn: 'Class rescheduled',
      titleBn: 'ক্লাসের সময় পরিবর্তন',
      bodyEn: "Tomorrow's Math class moves from 4 PM to 5 PM.",
      bodyBn: 'আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।',
      publishedAt: '09:45:00',
      isRead: false,
    ),
    const Notice(
      id: 'n_002',
      category: NoticeCategory.general,
      titleEn: 'Holiday notice',
      titleBn: 'ছুটির বিজ্ঞপ্তি',
      bodyEn: 'Classes will be off on Monday.',
      bodyBn: 'সোমবার ক্লাস বন্ধ থাকবে।',
      publishedAt: '11:59:59',
      isRead: true,
    ),
  ];

  @override
  bool failNextLoad = false;

  @override
  bool failNextSave = false;

  @override
  bool simulateEmpty = false;

  Duration delay = Duration.zero;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }
    if (failNextLoad) {
      failNextLoad = false;
      throw Exception('Network error');
    }
    if (simulateEmpty) return [];
    return List.of(data);
  }

  @override
  Future<void> markAsRead(String id) async {
    if (failNextSave) {
      failNextSave = false;
      throw Exception('Save error');
    }
    data = data.map((n) => n.id == id ? n.copyWith(isRead: true) : n).toList();
  }

  @override
  Future<void> markAsUnread(String id) async {
    if (failNextSave) {
      failNextSave = false;
      throw Exception('Save error');
    }
    data = data.map((n) => n.id == id ? n.copyWith(isRead: false) : n).toList();
  }

  @override
  Future<int> markAllAsRead() async {
    if (failNextSave) {
      failNextSave = false;
      throw Exception('Save error');
    }
    final count = data.where((n) => !n.isRead).length;
    data = data.map((n) => n.copyWith(isRead: true)).toList();
    return count;
  }

  @override
  Future<void> resetReadStates() async {}
}

class _TestAssetLoader extends AssetLoader {
  const _TestAssetLoader(this.translations);

  final Map<String, dynamic> translations;

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) async {
    return translations;
  }
}

Widget _buildTestApp(
  _TestNoticeRepository repo,
  Map<String, dynamic> translations,
) {
  return EasyLocalization(
    supportedLocales: const [Locale('en'), Locale('bn')],
    path: 'assets/translations',
    assetLoader: _TestAssetLoader(translations),
    fallbackLocale: const Locale('en'),
    startLocale: const Locale('en'),
    child: ProviderScope(
      overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
      child: Builder(
        builder: (context) => MaterialApp(
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          theme: AppTheme.lightTheme,
          home: const NoticesPage(),
        ),
      ),
    ),
  );
}

void main() {
  late Map<String, dynamic> enTranslations;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
    final raw = await rootBundle.loadString('assets/translations/en.json');
    enTranslations = jsonDecode(raw) as Map<String, dynamic>;
  });

  testWidgets('shows skeleton loading then displays notices', (tester) async {
    final repo = _TestNoticeRepository()
      ..delay = const Duration(milliseconds: 200);

    await tester.pumpWidget(_buildTestApp(repo, enTranslations));
    await tester.pump();
    expect(find.byType(NoticeSkeletonList), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();

    expect(find.text('Class rescheduled'), findsOneWidget);
    expect(find.text('Holiday notice'), findsOneWidget);
    expect(find.text('New'), findsOneWidget);
  });

  testWidgets('tapping notice expands in place and decrements unread badge', (
    tester,
  ) async {
    final repo = _TestNoticeRepository();

    await tester.pumpWidget(_buildTestApp(repo, enTranslations));
    await tester.pumpAndSettle();

    expect(find.text('1'), findsOneWidget);
    expect(
      find.text("Tomorrow's Math class moves from 4 PM to 5 PM."),
      findsNothing,
    );

    await tester.tap(find.text('Class rescheduled'));
    await tester.pumpAndSettle();

    expect(
      find.text("Tomorrow's Math class moves from 4 PM to 5 PM."),
      findsOneWidget,
    );
    expect(find.text('New'), findsNothing);
    expect(find.text('1'), findsNothing);

    await tester.tap(find.text('Unread'));
    await tester.pumpAndSettle();
    expect(find.text("You're all caught up"), findsOneWidget);
  });

  testWidgets('failed save rolls back and shows Retry snackbar', (
    tester,
  ) async {
    final repo = _TestNoticeRepository()..failNextSave = true;

    await tester.pumpWidget(_buildTestApp(repo, enTranslations));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Class rescheduled'));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't mark as read"), findsOneWidget);
    expect(find.text('RETRY'), findsOneWidget);
    expect(find.text('New'), findsOneWidget);
  });

  testWidgets('error state shows Retry button and recovers on tap', (
    tester,
  ) async {
    final repo = _TestNoticeRepository()..failNextLoad = true;

    await tester.pumpWidget(_buildTestApp(repo, enTranslations));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't load notices"), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('Class rescheduled'), findsOneWidget);
  });

  testWidgets(
    'tapping notice in Unread tab keeps it expanded until collapsed',
    (tester) async {
      final repo = _TestNoticeRepository();

      await tester.pumpWidget(_buildTestApp(repo, enTranslations));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Unread'));
      await tester.pumpAndSettle();

      expect(find.text('Class rescheduled'), findsOneWidget);

      await tester.tap(find.text('Class rescheduled'));
      await tester.pumpAndSettle();

      expect(find.text('Class rescheduled'), findsOneWidget);
      expect(
        find.text("Tomorrow's Math class moves from 4 PM to 5 PM."),
        findsOneWidget,
      );

      await tester.tap(find.text('Class rescheduled'));
      await tester.pumpAndSettle();
      expect(find.text("You're all caught up"), findsOneWidget);
    },
  );
}
