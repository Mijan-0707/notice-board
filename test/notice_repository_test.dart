import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/features/notices/data/datasources/mock_notice_api.dart';
import 'package:notice_board/features/notices/data/datasources/notice_local_storage.dart';
import 'package:notice_board/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late NoticeLocalStorage localStorage;
  late MockNoticeApi api;
  late NoticeRepositoryImpl repository;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    localStorage = NoticeLocalStorage(prefs);
    api = MockNoticeApi(
      localStorage: localStorage,
      assetBundle: rootBundle,
      fetchDelay: Duration.zero,
      mutationDelay: Duration.zero,
    );
    repository = NoticeRepositoryImpl(api: api, localStorage: localStorage);
  });

  test('fetches all 12 notices from local JSON asset', () async {
    final notices = await repository.fetchNotices();
    expect(notices.length, 12);
    expect(notices.first.id, 'n_001');
    expect(notices.first.isRead, false);
  });

  test(
    'markAsRead persists in local storage across simulated restart',
    () async {
      await repository.markAsRead('n_001');

      // Simulate app restart with a brand new MockNoticeApi reading same prefs.
      final prefs = await SharedPreferences.getInstance();
      final restartedStorage = NoticeLocalStorage(prefs);
      final restartedApi = MockNoticeApi(
        localStorage: restartedStorage,
        assetBundle: rootBundle,
        fetchDelay: Duration.zero,
        mutationDelay: Duration.zero,
      );
      final restartedRepo = NoticeRepositoryImpl(
        api: restartedApi,
        localStorage: restartedStorage,
      );

      final notices = await restartedRepo.fetchNotices();
      final n001 = notices.firstWhere((n) => n.id == 'n_001');
      expect(n001.isRead, true);
    },
  );

  test('failNextLoad fails once then succeeds on retry', () async {
    repository.failNextLoad = true;
    expect(repository.failNextLoad, true);

    await expectLater(repository.fetchNotices(), throwsException);
    expect(repository.failNextLoad, false);

    final notices = await repository.fetchNotices();
    expect(notices.length, 12);
  });

  test('failNextSave fails once then succeeds on retry', () async {
    repository.failNextSave = true;

    await expectLater(repository.markAsRead('n_001'), throwsException);
    expect(repository.failNextSave, false);

    await repository.markAsRead('n_001');
    final notices = await repository.fetchNotices();
    expect(notices.firstWhere((n) => n.id == 'n_001').isRead, true);
  });

  test('simulateEmpty returns empty list when enabled', () async {
    repository.simulateEmpty = true;
    final notices = await repository.fetchNotices();
    expect(notices, isEmpty);
  });
}
