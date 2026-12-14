// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticeNotifier)
final noticeProvider = NoticeNotifierProvider._();

final class NoticeNotifierProvider
    extends $NotifierProvider<NoticeNotifier, NoticeState> {
  NoticeNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeNotifierHash();

  @$internal
  @override
  NoticeNotifier create() => NoticeNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeState>(value),
    );
  }
}

String _$noticeNotifierHash() => r'33391f34f7b634b5000f5c41dd2d7142d083670d';

abstract class _$NoticeNotifier extends $Notifier<NoticeState> {
  NoticeState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticeState, NoticeState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeState, NoticeState>,
              NoticeState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
