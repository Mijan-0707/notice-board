import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_repository.g.dart';

/// Contract for fetching and updating notices.
/// Presentation layer depends only on this interface, never on `data/`.
abstract class NoticeRepository {
  Future<List<Notice>> fetchNotices({bool unreadOnly = false});

  Future<void> markAsRead(String id);

  Future<void> markAsUnread(String id);

  Future<int> markAllAsRead();

  Future<void> resetReadStates();

  bool get failNextLoad;
  set failNextLoad(bool value);

  bool get failNextSave;
  set failNextSave(bool value);

  bool get simulateEmpty;
  set simulateEmpty(bool value);
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  throw UnimplementedError(
    'noticeRepositoryProvider must be overridden in ProviderScope.',
  );
}
