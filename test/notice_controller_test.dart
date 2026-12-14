import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_board/features/notices/presentation/providers/notice_notifier.dart';
import 'package:notice_board/features/notices/presentation/providers/notice_state.dart';

class FakeNoticeRepository implements NoticeRepository {
  List<Notice> items = [
    const Notice(
      id: 'n_1',
      category: NoticeCategory.exams,
      titleEn: 'Exam 1',
      titleBn: 'পরীক্ষা ১',
      bodyEn: 'Body 1',
      bodyBn: 'বিস্তারিত ১',
      publishedAt: '10:00:00',
      isRead: false,
    ),
    const Notice(
      id: 'n_2',
      category: NoticeCategory.classes,
      titleEn: 'Class 2',
      titleBn: 'ক্লাস ২',
      bodyEn: 'Body 2',
      bodyBn: 'বিস্তারিত ২',
      publishedAt: '11:00:00',
      isRead: true,
    ),
  ];

  int markReadCalls = 0;
  Completer<void>? pendingCompleter;

  @override
  bool failNextLoad = false;

  @override
  bool failNextSave = false;

  @override
  bool simulateEmpty = false;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    if (failNextLoad) {
      failNextLoad = false;
      throw Exception('Load error');
    }
    if (simulateEmpty) return [];
    return unreadOnly ? items.where((n) => !n.isRead).toList() : List.of(items);
  }

  @override
  Future<void> markAsRead(String id) async {
    markReadCalls++;
    if (pendingCompleter != null) {
      await pendingCompleter!.future;
    }
    if (failNextSave) {
      failNextSave = false;
      throw Exception('Save error');
    }
    items = items
        .map((n) => n.id == id ? n.copyWith(isRead: true) : n)
        .toList();
  }

  @override
  Future<void> markAsUnread(String id) async {
    if (failNextSave) {
      failNextSave = false;
      throw Exception('Save error');
    }
    items = items
        .map((n) => n.id == id ? n.copyWith(isRead: false) : n)
        .toList();
  }

  @override
  Future<int> markAllAsRead() async {
    if (failNextSave) {
      failNextSave = false;
      throw Exception('Save error');
    }
    final count = items.where((n) => !n.isRead).length;
    items = items.map((n) => n.copyWith(isRead: true)).toList();
    return count;
  }

  @override
  Future<void> resetReadStates() async {}
}

void main() {
  late FakeNoticeRepository repo;
  late ProviderContainer container;

  setUp(() {
    repo = FakeNoticeRepository();
    container = ProviderContainer(
      overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
    );
    container.listen(noticeProvider, (_, _) {});
  });

  tearDown(() {
    container.dispose();
  });

  test('loads notices and computes unreadCount', () async {
    final notifier = container.read(noticeProvider.notifier);
    await notifier.loadNotices();

    final state = container.read(noticeProvider);
    expect(state.status, NoticeViewStatus.loaded);
    expect(state.notices.length, 2);
    expect(state.unreadCount, 1);
  });

  test(
    'optimistically marks notice read on tap and expands in place',
    () async {
      final notifier = container.read(noticeProvider.notifier);
      await notifier.loadNotices();

      final unread = container.read(noticeProvider).notices.first;
      await notifier.onNoticeTapped(unread);

      final state = container.read(noticeProvider);
      expect(state.isExpanded('n_1'), true);
      expect(state.notices.first.isRead, true);
      expect(state.unreadCount, 0);
    },
  );

  test('rolls back to unread when markAsRead fails', () async {
    final notifier = container.read(noticeProvider.notifier);
    await notifier.loadNotices();
    repo.failNextSave = true;

    await notifier.onNoticeTapped(container.read(noticeProvider).notices.first);

    final state = container.read(noticeProvider);
    expect(state.notices.first.isRead, false);
    expect(state.unreadCount, 1);
    expect(state.snackbarEvent?.messageKey, 'save_failed_single');
  });

  test('protects against double taps while markAsRead is in-flight', () async {
    final notifier = container.read(noticeProvider.notifier);
    await notifier.loadNotices();
    repo.pendingCompleter = Completer<void>();

    final target = container.read(noticeProvider).notices.first;
    final firstTap = notifier.onNoticeTapped(target);
    final secondTap = notifier.onNoticeTapped(target);

    repo.pendingCompleter!.complete();
    await Future.wait([firstTap, secondTap]);

    expect(repo.markReadCalls, 1);
  });

  test(
    'markAllAsRead optimistically updates and rolls back on failure',
    () async {
      final notifier = container.read(noticeProvider.notifier);
      await notifier.loadNotices();
      repo.failNextSave = true;

      await notifier.markAllAsRead();
      expect(container.read(noticeProvider).unreadCount, 1);
      expect(container.read(noticeProvider).notices.first.isRead, false);

      await notifier.markAllAsRead();
      expect(container.read(noticeProvider).unreadCount, 0);
    },
  );

  test('filters by unread and category', () async {
    final notifier = container.read(noticeProvider.notifier);
    await notifier.loadNotices();

    notifier.setFilter(NoticeFilter.unread);
    expect(container.read(noticeProvider).filteredNotices.map((n) => n.id), [
      'n_1',
    ]);

    notifier.setFilter(NoticeFilter.classes);
    expect(container.read(noticeProvider).filteredNotices.map((n) => n.id), [
      'n_2',
    ]);

    notifier.setFilter(NoticeFilter.all);
    expect(container.read(noticeProvider).filteredNotices.length, 2);
  });

  test(
    'keeps tapped notice visible & expanded in Unread filter until collapsed',
    () async {
      final notifier = container.read(noticeProvider.notifier);
      await notifier.loadNotices();
      notifier.setFilter(NoticeFilter.unread);
      expect(container.read(noticeProvider).filteredNotices.map((n) => n.id), [
        'n_1',
      ]);

      await notifier.onNoticeTapped(
        container.read(noticeProvider).notices.first,
      );

      var state = container.read(noticeProvider);
      expect(state.unreadCount, 0);
      expect(state.isExpanded('n_1'), true);
      expect(state.filteredNotices.map((n) => n.id), ['n_1']);

      await notifier.onNoticeTapped(state.notices.first);
      state = container.read(noticeProvider);
      expect(state.isExpanded('n_1'), false);
      expect(state.filteredNotices, isEmpty);
    },
  );
}
