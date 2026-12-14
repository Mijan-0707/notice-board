// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeState implements DiagnosticableTreeMixin {

 List<Notice> get notices; NoticeViewStatus get status; NoticeFilter get selectedFilter; Set<String> get expandedIds; Set<String> get unreadPinnedIds; Set<String> get pendingMutationIds; bool get isMarkingAll; bool get failNextLoad; bool get failNextSave; bool get simulateEmpty; NoticeSnackbarEvent? get snackbarEvent;
/// Create a copy of NoticeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeStateCopyWith<NoticeState> get copyWith => _$NoticeStateCopyWithImpl<NoticeState>(this as NoticeState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'NoticeState'))
    ..add(DiagnosticsProperty('notices', notices))..add(DiagnosticsProperty('status', status))..add(DiagnosticsProperty('selectedFilter', selectedFilter))..add(DiagnosticsProperty('expandedIds', expandedIds))..add(DiagnosticsProperty('unreadPinnedIds', unreadPinnedIds))..add(DiagnosticsProperty('pendingMutationIds', pendingMutationIds))..add(DiagnosticsProperty('isMarkingAll', isMarkingAll))..add(DiagnosticsProperty('failNextLoad', failNextLoad))..add(DiagnosticsProperty('failNextSave', failNextSave))..add(DiagnosticsProperty('simulateEmpty', simulateEmpty))..add(DiagnosticsProperty('snackbarEvent', snackbarEvent));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeState&&const DeepCollectionEquality().equals(other.notices, notices)&&(identical(other.status, status) || other.status == status)&&(identical(other.selectedFilter, selectedFilter) || other.selectedFilter == selectedFilter)&&const DeepCollectionEquality().equals(other.expandedIds, expandedIds)&&const DeepCollectionEquality().equals(other.unreadPinnedIds, unreadPinnedIds)&&const DeepCollectionEquality().equals(other.pendingMutationIds, pendingMutationIds)&&(identical(other.isMarkingAll, isMarkingAll) || other.isMarkingAll == isMarkingAll)&&(identical(other.failNextLoad, failNextLoad) || other.failNextLoad == failNextLoad)&&(identical(other.failNextSave, failNextSave) || other.failNextSave == failNextSave)&&(identical(other.simulateEmpty, simulateEmpty) || other.simulateEmpty == simulateEmpty)&&(identical(other.snackbarEvent, snackbarEvent) || other.snackbarEvent == snackbarEvent));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(notices),status,selectedFilter,const DeepCollectionEquality().hash(expandedIds),const DeepCollectionEquality().hash(unreadPinnedIds),const DeepCollectionEquality().hash(pendingMutationIds),isMarkingAll,failNextLoad,failNextSave,simulateEmpty,snackbarEvent);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'NoticeState(notices: $notices, status: $status, selectedFilter: $selectedFilter, expandedIds: $expandedIds, unreadPinnedIds: $unreadPinnedIds, pendingMutationIds: $pendingMutationIds, isMarkingAll: $isMarkingAll, failNextLoad: $failNextLoad, failNextSave: $failNextSave, simulateEmpty: $simulateEmpty, snackbarEvent: $snackbarEvent)';
}


}

/// @nodoc
abstract mixin class $NoticeStateCopyWith<$Res>  {
  factory $NoticeStateCopyWith(NoticeState value, $Res Function(NoticeState) _then) = _$NoticeStateCopyWithImpl;
@useResult
$Res call({
 List<Notice> notices, NoticeViewStatus status, NoticeFilter selectedFilter, Set<String> expandedIds, Set<String> unreadPinnedIds, Set<String> pendingMutationIds, bool isMarkingAll, bool failNextLoad, bool failNextSave, bool simulateEmpty, NoticeSnackbarEvent? snackbarEvent
});




}
/// @nodoc
class _$NoticeStateCopyWithImpl<$Res>
    implements $NoticeStateCopyWith<$Res> {
  _$NoticeStateCopyWithImpl(this._self, this._then);

  final NoticeState _self;
  final $Res Function(NoticeState) _then;

/// Create a copy of NoticeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? status = null,Object? selectedFilter = null,Object? expandedIds = null,Object? unreadPinnedIds = null,Object? pendingMutationIds = null,Object? isMarkingAll = null,Object? failNextLoad = null,Object? failNextSave = null,Object? simulateEmpty = null,Object? snackbarEvent = freezed,}) {
  return _then(NoticeState(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as NoticeViewStatus,selectedFilter: null == selectedFilter ? _self.selectedFilter : selectedFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedIds: null == expandedIds ? _self.expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,unreadPinnedIds: null == unreadPinnedIds ? _self.unreadPinnedIds : unreadPinnedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,pendingMutationIds: null == pendingMutationIds ? _self.pendingMutationIds : pendingMutationIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAll: null == isMarkingAll ? _self.isMarkingAll : isMarkingAll // ignore: cast_nullable_to_non_nullable
as bool,failNextLoad: null == failNextLoad ? _self.failNextLoad : failNextLoad // ignore: cast_nullable_to_non_nullable
as bool,failNextSave: null == failNextSave ? _self.failNextSave : failNextSave // ignore: cast_nullable_to_non_nullable
as bool,simulateEmpty: null == simulateEmpty ? _self.simulateEmpty : simulateEmpty // ignore: cast_nullable_to_non_nullable
as bool,snackbarEvent: freezed == snackbarEvent ? _self.snackbarEvent : snackbarEvent // ignore: cast_nullable_to_non_nullable
as NoticeSnackbarEvent?,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeState].
extension NoticeStatePatterns on NoticeState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeState value)  $default,){
final _that = this;
switch (_that) {
case _NoticeState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeViewStatus status,  NoticeFilter selectedFilter,  Set<String> expandedIds,  Set<String> unreadPinnedIds,  Set<String> pendingMutationIds,  bool isMarkingAll,  bool failNextLoad,  bool failNextSave,  bool simulateEmpty,  NoticeSnackbarEvent? snackbarEvent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeState() when $default != null:
return $default(_that.notices,_that.status,_that.selectedFilter,_that.expandedIds,_that.unreadPinnedIds,_that.pendingMutationIds,_that.isMarkingAll,_that.failNextLoad,_that.failNextSave,_that.simulateEmpty,_that.snackbarEvent);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeViewStatus status,  NoticeFilter selectedFilter,  Set<String> expandedIds,  Set<String> unreadPinnedIds,  Set<String> pendingMutationIds,  bool isMarkingAll,  bool failNextLoad,  bool failNextSave,  bool simulateEmpty,  NoticeSnackbarEvent? snackbarEvent)  $default,) {final _that = this;
switch (_that) {
case _NoticeState():
return $default(_that.notices,_that.status,_that.selectedFilter,_that.expandedIds,_that.unreadPinnedIds,_that.pendingMutationIds,_that.isMarkingAll,_that.failNextLoad,_that.failNextSave,_that.simulateEmpty,_that.snackbarEvent);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> notices,  NoticeViewStatus status,  NoticeFilter selectedFilter,  Set<String> expandedIds,  Set<String> unreadPinnedIds,  Set<String> pendingMutationIds,  bool isMarkingAll,  bool failNextLoad,  bool failNextSave,  bool simulateEmpty,  NoticeSnackbarEvent? snackbarEvent)?  $default,) {final _that = this;
switch (_that) {
case _NoticeState() when $default != null:
return $default(_that.notices,_that.status,_that.selectedFilter,_that.expandedIds,_that.unreadPinnedIds,_that.pendingMutationIds,_that.isMarkingAll,_that.failNextLoad,_that.failNextSave,_that.simulateEmpty,_that.snackbarEvent);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeState extends NoticeState with DiagnosticableTreeMixin {
  const _NoticeState({ List<Notice> notices = const <Notice>[], this.status = NoticeViewStatus.loading, this.selectedFilter = NoticeFilter.all,  Set<String> expandedIds = const <String>{},  Set<String> unreadPinnedIds = const <String>{},  Set<String> pendingMutationIds = const <String>{}, this.isMarkingAll = false, this.failNextLoad = false, this.failNextSave = false, this.simulateEmpty = false, this.snackbarEvent}): _notices = notices,_expandedIds = expandedIds,_unreadPinnedIds = unreadPinnedIds,_pendingMutationIds = pendingMutationIds,super._();
  

 final  List<Notice> _notices;
@override@JsonKey() List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override@JsonKey() final  NoticeViewStatus status;
@override@JsonKey() final  NoticeFilter selectedFilter;
 final  Set<String> _expandedIds;
@override@JsonKey() Set<String> get expandedIds {
  if (_expandedIds is EqualUnmodifiableSetView) return _expandedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_expandedIds);
}

 final  Set<String> _unreadPinnedIds;
@override@JsonKey() Set<String> get unreadPinnedIds {
  if (_unreadPinnedIds is EqualUnmodifiableSetView) return _unreadPinnedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_unreadPinnedIds);
}

 final  Set<String> _pendingMutationIds;
@override@JsonKey() Set<String> get pendingMutationIds {
  if (_pendingMutationIds is EqualUnmodifiableSetView) return _pendingMutationIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pendingMutationIds);
}

@override@JsonKey() final  bool isMarkingAll;
@override@JsonKey() final  bool failNextLoad;
@override@JsonKey() final  bool failNextSave;
@override@JsonKey() final  bool simulateEmpty;
@override final  NoticeSnackbarEvent? snackbarEvent;

/// Create a copy of NoticeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeStateCopyWith<_NoticeState> get copyWith => __$NoticeStateCopyWithImpl<_NoticeState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'NoticeState'))
    ..add(DiagnosticsProperty('notices', notices))..add(DiagnosticsProperty('status', status))..add(DiagnosticsProperty('selectedFilter', selectedFilter))..add(DiagnosticsProperty('expandedIds', expandedIds))..add(DiagnosticsProperty('unreadPinnedIds', unreadPinnedIds))..add(DiagnosticsProperty('pendingMutationIds', pendingMutationIds))..add(DiagnosticsProperty('isMarkingAll', isMarkingAll))..add(DiagnosticsProperty('failNextLoad', failNextLoad))..add(DiagnosticsProperty('failNextSave', failNextSave))..add(DiagnosticsProperty('simulateEmpty', simulateEmpty))..add(DiagnosticsProperty('snackbarEvent', snackbarEvent));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeState&&const DeepCollectionEquality().equals(other._notices, _notices)&&(identical(other.status, status) || other.status == status)&&(identical(other.selectedFilter, selectedFilter) || other.selectedFilter == selectedFilter)&&const DeepCollectionEquality().equals(other._expandedIds, _expandedIds)&&const DeepCollectionEquality().equals(other._unreadPinnedIds, _unreadPinnedIds)&&const DeepCollectionEquality().equals(other._pendingMutationIds, _pendingMutationIds)&&(identical(other.isMarkingAll, isMarkingAll) || other.isMarkingAll == isMarkingAll)&&(identical(other.failNextLoad, failNextLoad) || other.failNextLoad == failNextLoad)&&(identical(other.failNextSave, failNextSave) || other.failNextSave == failNextSave)&&(identical(other.simulateEmpty, simulateEmpty) || other.simulateEmpty == simulateEmpty)&&(identical(other.snackbarEvent, snackbarEvent) || other.snackbarEvent == snackbarEvent));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices),status,selectedFilter,const DeepCollectionEquality().hash(_expandedIds),const DeepCollectionEquality().hash(_unreadPinnedIds),const DeepCollectionEquality().hash(_pendingMutationIds),isMarkingAll,failNextLoad,failNextSave,simulateEmpty,snackbarEvent);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'NoticeState(notices: $notices, status: $status, selectedFilter: $selectedFilter, expandedIds: $expandedIds, unreadPinnedIds: $unreadPinnedIds, pendingMutationIds: $pendingMutationIds, isMarkingAll: $isMarkingAll, failNextLoad: $failNextLoad, failNextSave: $failNextSave, simulateEmpty: $simulateEmpty, snackbarEvent: $snackbarEvent)';
}


}

/// @nodoc
abstract mixin class _$NoticeStateCopyWith<$Res> implements $NoticeStateCopyWith<$Res> {
  factory _$NoticeStateCopyWith(_NoticeState value, $Res Function(_NoticeState) _then) = __$NoticeStateCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> notices, NoticeViewStatus status, NoticeFilter selectedFilter, Set<String> expandedIds, Set<String> unreadPinnedIds, Set<String> pendingMutationIds, bool isMarkingAll, bool failNextLoad, bool failNextSave, bool simulateEmpty, NoticeSnackbarEvent? snackbarEvent
});




}
/// @nodoc
class __$NoticeStateCopyWithImpl<$Res>
    implements _$NoticeStateCopyWith<$Res> {
  __$NoticeStateCopyWithImpl(this._self, this._then);

  final _NoticeState _self;
  final $Res Function(_NoticeState) _then;

/// Create a copy of NoticeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? status = null,Object? selectedFilter = null,Object? expandedIds = null,Object? unreadPinnedIds = null,Object? pendingMutationIds = null,Object? isMarkingAll = null,Object? failNextLoad = null,Object? failNextSave = null,Object? simulateEmpty = null,Object? snackbarEvent = freezed,}) {
  return _then(_NoticeState(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as NoticeViewStatus,selectedFilter: null == selectedFilter ? _self.selectedFilter : selectedFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedIds: null == expandedIds ? _self._expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,unreadPinnedIds: null == unreadPinnedIds ? _self._unreadPinnedIds : unreadPinnedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,pendingMutationIds: null == pendingMutationIds ? _self._pendingMutationIds : pendingMutationIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAll: null == isMarkingAll ? _self.isMarkingAll : isMarkingAll // ignore: cast_nullable_to_non_nullable
as bool,failNextLoad: null == failNextLoad ? _self.failNextLoad : failNextLoad // ignore: cast_nullable_to_non_nullable
as bool,failNextSave: null == failNextSave ? _self.failNextSave : failNextSave // ignore: cast_nullable_to_non_nullable
as bool,simulateEmpty: null == simulateEmpty ? _self.simulateEmpty : simulateEmpty // ignore: cast_nullable_to_non_nullable
as bool,snackbarEvent: freezed == snackbarEvent ? _self.snackbarEvent : snackbarEvent // ignore: cast_nullable_to_non_nullable
as NoticeSnackbarEvent?,
  ));
}


}

// dart format on
