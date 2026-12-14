import 'package:notice_board/features/notices/data/datasources/mock_notice_api.dart';
import 'package:notice_board/features/notices/data/datasources/notice_local_storage.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';

/// Coordinates [MockNoticeApi] and [NoticeLocalStorage].
class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({required this._api, required this._localStorage});

  final MockNoticeApi _api;
  final NoticeLocalStorage _localStorage;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    final models = await _api.getNotices(unreadOnly: unreadOnly);
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<void> markAsRead(String id) async {
    await _api.markAsRead(id);
    await _localStorage.saveReadState(id, true);
  }

  @override
  Future<void> markAsUnread(String id) async {
    await _api.markAsUnread(id);
    await _localStorage.saveReadState(id, false);
  }

  @override
  Future<int> markAllAsRead() async {
    final updated = await _api.markAllAsRead();
    await _localStorage.saveAllRead(_api.loadedNoticeIds);
    return updated;
  }

  @override
  Future<void> resetReadStates() async {
    await _localStorage.clearAll();
    await _api.resetInMemoryState();
  }

  @override
  bool get failNextLoad => _api.failNextLoad;

  @override
  set failNextLoad(bool value) => _api.failNextLoad = value;

  @override
  bool get failNextSave => _api.failNextSave;

  @override
  set failNextSave(bool value) => _api.failNextSave = value;

  @override
  bool get simulateEmpty => _api.simulateEmpty;

  @override
  set simulateEmpty(bool value) => _api.simulateEmpty = value;
}
