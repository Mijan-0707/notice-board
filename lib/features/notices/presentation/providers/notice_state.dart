import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';

part 'notice_state.freezed.dart';

enum NoticeFilter {
  all,
  unread,
  exams,
  classes,
  general;

  String get translationKey {
    switch (this) {
      case NoticeFilter.all:
        return 'filter_all';
      case NoticeFilter.unread:
        return 'filter_unread';
      case NoticeFilter.exams:
        return 'filter_exams';
      case NoticeFilter.classes:
        return 'filter_classes';
      case NoticeFilter.general:
        return 'filter_general';
    }
  }
}

enum NoticeViewStatus { loading, loaded, empty, error }

enum NoticeSnackbarType { retry, undo }

class NoticeSnackbarEvent {
  NoticeSnackbarEvent({
    required this.messageKey,
    required this.type,
    required this.onAction,
  }) : id = UniqueKey();

  final Key id;
  final String messageKey;
  final NoticeSnackbarType type;
  final VoidCallback onAction;
}

@freezed
abstract class NoticeState with _$NoticeState {
  const NoticeState._();

  const factory NoticeState({
    @Default(<Notice>[]) List<Notice> notices,
    @Default(NoticeViewStatus.loading) NoticeViewStatus status,
    @Default(NoticeFilter.all) NoticeFilter selectedFilter,
    @Default(<String>{}) Set<String> expandedIds,
    @Default(<String>{}) Set<String> unreadPinnedIds,
    @Default(<String>{}) Set<String> pendingMutationIds,
    @Default(false) bool isMarkingAll,
    @Default(false) bool failNextLoad,
    @Default(false) bool failNextSave,
    @Default(false) bool simulateEmpty,
    NoticeSnackbarEvent? snackbarEvent,
  }) = _NoticeState;

  int get unreadCount => notices.where((n) => !n.isRead).length;

  bool get hasUnread => unreadCount > 0;

  bool isExpanded(String id) => expandedIds.contains(id);

  List<Notice> get filteredNotices {
    switch (selectedFilter) {
      case NoticeFilter.all:
        return notices;
      case NoticeFilter.unread:
        return notices
            .where((n) => !n.isRead || unreadPinnedIds.contains(n.id))
            .toList();
      case NoticeFilter.exams:
        return notices
            .where((n) => n.category == NoticeCategory.exams)
            .toList();
      case NoticeFilter.classes:
        return notices
            .where((n) => n.category == NoticeCategory.classes)
            .toList();
      case NoticeFilter.general:
        return notices
            .where((n) => n.category == NoticeCategory.general)
            .toList();
    }
  }
}
