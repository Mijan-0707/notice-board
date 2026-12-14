import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

/// Category of a school notice.
enum NoticeCategory {
  classes,
  exams,
  general;

  static NoticeCategory fromRaw(String raw) {
    switch (raw.toLowerCase()) {
      case 'classes':
        return NoticeCategory.classes;
      case 'exams':
        return NoticeCategory.exams;
      default:
        return NoticeCategory.general;
    }
  }

  String get translationKey {
    switch (this) {
      case NoticeCategory.classes:
        return 'filter_classes';
      case NoticeCategory.exams:
        return 'filter_exams';
      case NoticeCategory.general:
        return 'filter_general';
    }
  }
}

/// Domain entity representing a single notice item.
@freezed
abstract class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    required bool isRead,
    String? attachmentUrl,
    String? attachmentLabelEn,
    String? attachmentLabelBn,
  }) = _Notice;

  bool get hasAttachment =>
      attachmentUrl != null && attachmentUrl!.trim().isNotEmpty;

  String localizedTitle(String languageCode) =>
      languageCode == 'bn' ? titleBn : titleEn;

  String localizedBody(String languageCode) =>
      languageCode == 'bn' ? bodyBn : bodyEn;

  String localizedAttachmentLabel(String languageCode) {
    if (languageCode == 'bn') {
      return attachmentLabelBn ?? attachmentUrl ?? '';
    }
    return attachmentLabelEn ?? attachmentUrl ?? '';
  }
}
