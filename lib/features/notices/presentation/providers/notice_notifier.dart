import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_board/features/notices/presentation/providers/notice_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_notifier.g.dart';

@riverpod
class NoticeNotifier extends _$NoticeNotifier {
  @override
  NoticeState build() {
    final repo = ref.read(noticeRepositoryProvider);
    Future.microtask(loadNotices);
    return NoticeState(
      failNextLoad: repo.failNextLoad,
      failNextSave: repo.failNextSave,
      simulateEmpty: repo.simulateEmpty,
    );
  }

  NoticeRepository get _repository => ref.read(noticeRepositoryProvider);

  Future<void> loadNotices({bool showSkeleton = true}) async {
    state = state.copyWith(
      status: showSkeleton ? NoticeViewStatus.loading : state.status,
      unreadPinnedIds: const {},
    );

    try {
      final result = await _repository.fetchNotices();
      if (!ref.mounted) return;
      state = state.copyWith(
        notices: result,
        status: result.isEmpty
            ? NoticeViewStatus.empty
            : NoticeViewStatus.loaded,
        failNextLoad: _repository.failNextLoad,
        failNextSave: _repository.failNextSave,
        simulateEmpty: _repository.simulateEmpty,
      );
    } catch (_) {
      if (!ref.mounted) return;
      state = state.copyWith(
        status: NoticeViewStatus.error,
        failNextLoad: _repository.failNextLoad,
        failNextSave: _repository.failNextSave,
        simulateEmpty: _repository.simulateEmpty,
      );
    }
  }

  Future<void> refreshNotices() => loadNotices(showSkeleton: false);

  void setFilter(NoticeFilter filter) {
    state = state.copyWith(selectedFilter: filter, unreadPinnedIds: const {});
  }

  /// Expands/collapses a notice in place and optimistically marks it read.
  Future<void> onNoticeTapped(Notice notice) async {
    final nextExpanded = Set<String>.from(state.expandedIds);
    final nextPinned = Set<String>.from(state.unreadPinnedIds);

    if (nextExpanded.contains(notice.id)) {
      nextExpanded.remove(notice.id);
      nextPinned.remove(notice.id);
    } else {
      nextExpanded.add(notice.id);
      if (state.selectedFilter == NoticeFilter.unread && !notice.isRead) {
        nextPinned.add(notice.id);
      }
    }

    state = state.copyWith(
      expandedIds: nextExpanded,
      unreadPinnedIds: nextPinned,
    );

    if (notice.isRead) return;
    await _markSingleReadOptimistic(notice);
  }

  Future<void> _markSingleReadOptimistic(Notice notice) async {
    if (state.pendingMutationIds.contains(notice.id) || state.isMarkingAll) {
      return;
    }

    final nextPending = Set<String>.from(state.pendingMutationIds)
      ..add(notice.id);
    state = state.copyWith(
      pendingMutationIds: nextPending,
      notices: _withUpdatedReadState(state.notices, notice.id, true),
    );

    try {
      await _repository.markAsRead(notice.id);
      if (!ref.mounted) return;
      state = state.copyWith(failNextSave: _repository.failNextSave);
    } catch (_) {
      if (!ref.mounted) return;
      state = state.copyWith(
        notices: _withUpdatedReadState(state.notices, notice.id, false),
        failNextSave: _repository.failNextSave,
        snackbarEvent: NoticeSnackbarEvent(
          messageKey: 'save_failed_single',
          type: NoticeSnackbarType.retry,
          onAction: () =>
              _markSingleReadOptimistic(notice.copyWith(isRead: false)),
        ),
      );
    } finally {
      if (ref.mounted) {
        final cleaned = Set<String>.from(state.pendingMutationIds)
          ..remove(notice.id);
        state = state.copyWith(pendingMutationIds: cleaned);
      }
    }
  }

  /// Optimistically marks all notices as read, rolling back on failure.
  Future<void> markAllAsRead() async {
    if (state.isMarkingAll || !state.hasUnread) return;

    final snapshot = state.notices;
    state = state.copyWith(
      isMarkingAll: true,
      notices: state.notices.map((n) => n.copyWith(isRead: true)).toList(),
    );

    try {
      await _repository.markAllAsRead();
      if (!ref.mounted) return;
      state = state.copyWith(failNextSave: _repository.failNextSave);
    } catch (_) {
      if (!ref.mounted) return;
      state = state.copyWith(
        notices: snapshot,
        failNextSave: _repository.failNextSave,
        snackbarEvent: NoticeSnackbarEvent(
          messageKey: 'save_failed_all',
          type: NoticeSnackbarType.retry,
          onAction: markAllAsRead,
        ),
      );
    } finally {
      if (ref.mounted) {
        state = state.copyWith(isMarkingAll: false);
      }
    }
  }

  /// Bonus: Swipe to mark read/unread with undo or rollback on failure.
  Future<void> toggleReadBySwipe(Notice notice) async {
    if (state.pendingMutationIds.contains(notice.id) || state.isMarkingAll) {
      return;
    }

    final targetRead = !notice.isRead;
    final nextPending = Set<String>.from(state.pendingMutationIds)
      ..add(notice.id);
    state = state.copyWith(
      pendingMutationIds: nextPending,
      notices: _withUpdatedReadState(state.notices, notice.id, targetRead),
    );

    try {
      if (targetRead) {
        await _repository.markAsRead(notice.id);
      } else {
        await _repository.markAsUnread(notice.id);
      }
      if (!ref.mounted) return;
      state = state.copyWith(
        failNextSave: _repository.failNextSave,
        snackbarEvent: NoticeSnackbarEvent(
          messageKey: targetRead ? 'marked_as_read' : 'marked_as_unread',
          type: NoticeSnackbarType.undo,
          onAction: () => _undoSwipe(notice.id, !targetRead),
        ),
      );
    } catch (_) {
      if (!ref.mounted) return;
      state = state.copyWith(
        notices: _withUpdatedReadState(state.notices, notice.id, !targetRead),
        failNextSave: _repository.failNextSave,
        snackbarEvent: NoticeSnackbarEvent(
          messageKey: targetRead ? 'save_failed_single' : 'save_failed_unread',
          type: NoticeSnackbarType.retry,
          onAction: () => toggleReadBySwipe(notice),
        ),
      );
    } finally {
      if (ref.mounted) {
        final cleaned = Set<String>.from(state.pendingMutationIds)
          ..remove(notice.id);
        state = state.copyWith(pendingMutationIds: cleaned);
      }
    }
  }

  Future<void> _undoSwipe(String id, bool revertToRead) async {
    if (state.pendingMutationIds.contains(id)) return;
    final nextPending = Set<String>.from(state.pendingMutationIds)..add(id);
    state = state.copyWith(
      pendingMutationIds: nextPending,
      notices: _withUpdatedReadState(state.notices, id, revertToRead),
    );

    try {
      if (revertToRead) {
        await _repository.markAsRead(id);
      } else {
        await _repository.markAsUnread(id);
      }
      if (!ref.mounted) return;
      state = state.copyWith(failNextSave: _repository.failNextSave);
    } catch (_) {
      if (!ref.mounted) return;
      state = state.copyWith(
        notices: _withUpdatedReadState(state.notices, id, !revertToRead),
        failNextSave: _repository.failNextSave,
        snackbarEvent: NoticeSnackbarEvent(
          messageKey: revertToRead
              ? 'save_failed_single'
              : 'save_failed_unread',
          type: NoticeSnackbarType.retry,
          onAction: () => _undoSwipe(id, revertToRead),
        ),
      );
    } finally {
      if (ref.mounted) {
        final cleaned = Set<String>.from(state.pendingMutationIds)..remove(id);
        state = state.copyWith(pendingMutationIds: cleaned);
      }
    }
  }

  void setFailNextLoad(bool value) {
    _repository.failNextLoad = value;
    state = state.copyWith(failNextLoad: value);
  }

  void setFailNextSave(bool value) {
    _repository.failNextSave = value;
    state = state.copyWith(failNextSave: value);
  }

  void setSimulateEmpty(bool value) {
    _repository.simulateEmpty = value;
    state = state.copyWith(simulateEmpty: value);
  }

  Future<void> resetReadStates() async {
    state = state.copyWith(expandedIds: const {});
    await _repository.resetReadStates();
    await loadNotices();
  }

  void clearSnackbar() {
    state = state.copyWith(snackbarEvent: null);
  }

  List<Notice> _withUpdatedReadState(
    List<Notice> list,
    String id,
    bool isRead,
  ) {
    return list
        .map((n) => n.id == id ? n.copyWith(isRead: isRead) : n)
        .toList();
  }
}
