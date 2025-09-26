// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workout_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

WorkoutDraft _$WorkoutDraftFromJson(Map<String, dynamic> json) {
  return _WorkoutDraft.fromJson(json);
}

/// @nodoc
mixin _$WorkoutDraft {
  String get ownerId => throw _privateConstructorUsedError;
  String get focus => throw _privateConstructorUsedError;
  DateTime? get scheduledAt => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  List<WorkoutDraftEntry> get entries => throw _privateConstructorUsedError;

  /// Serializes this WorkoutDraft to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkoutDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkoutDraftCopyWith<WorkoutDraft> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkoutDraftCopyWith<$Res> {
  factory $WorkoutDraftCopyWith(
    WorkoutDraft value,
    $Res Function(WorkoutDraft) then,
  ) = _$WorkoutDraftCopyWithImpl<$Res, WorkoutDraft>;
  @useResult
  $Res call({
    String ownerId,
    String focus,
    DateTime? scheduledAt,
    String? notes,
    List<WorkoutDraftEntry> entries,
  });
}

/// @nodoc
class _$WorkoutDraftCopyWithImpl<$Res, $Val extends WorkoutDraft>
    implements $WorkoutDraftCopyWith<$Res> {
  _$WorkoutDraftCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkoutDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ownerId = null,
    Object? focus = null,
    Object? scheduledAt = freezed,
    Object? notes = freezed,
    Object? entries = null,
  }) {
    return _then(
      _value.copyWith(
            ownerId: null == ownerId
                ? _value.ownerId
                : ownerId // ignore: cast_nullable_to_non_nullable
                      as String,
            focus: null == focus
                ? _value.focus
                : focus // ignore: cast_nullable_to_non_nullable
                      as String,
            scheduledAt: freezed == scheduledAt
                ? _value.scheduledAt
                : scheduledAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            entries: null == entries
                ? _value.entries
                : entries // ignore: cast_nullable_to_non_nullable
                      as List<WorkoutDraftEntry>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WorkoutDraftImplCopyWith<$Res>
    implements $WorkoutDraftCopyWith<$Res> {
  factory _$$WorkoutDraftImplCopyWith(
    _$WorkoutDraftImpl value,
    $Res Function(_$WorkoutDraftImpl) then,
  ) = __$$WorkoutDraftImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String ownerId,
    String focus,
    DateTime? scheduledAt,
    String? notes,
    List<WorkoutDraftEntry> entries,
  });
}

/// @nodoc
class __$$WorkoutDraftImplCopyWithImpl<$Res>
    extends _$WorkoutDraftCopyWithImpl<$Res, _$WorkoutDraftImpl>
    implements _$$WorkoutDraftImplCopyWith<$Res> {
  __$$WorkoutDraftImplCopyWithImpl(
    _$WorkoutDraftImpl _value,
    $Res Function(_$WorkoutDraftImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkoutDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ownerId = null,
    Object? focus = null,
    Object? scheduledAt = freezed,
    Object? notes = freezed,
    Object? entries = null,
  }) {
    return _then(
      _$WorkoutDraftImpl(
        ownerId: null == ownerId
            ? _value.ownerId
            : ownerId // ignore: cast_nullable_to_non_nullable
                  as String,
        focus: null == focus
            ? _value.focus
            : focus // ignore: cast_nullable_to_non_nullable
                  as String,
        scheduledAt: freezed == scheduledAt
            ? _value.scheduledAt
            : scheduledAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        entries: null == entries
            ? _value._entries
            : entries // ignore: cast_nullable_to_non_nullable
                  as List<WorkoutDraftEntry>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkoutDraftImpl implements _WorkoutDraft {
  const _$WorkoutDraftImpl({
    required this.ownerId,
    this.focus = '',
    this.scheduledAt,
    this.notes,
    final List<WorkoutDraftEntry> entries = const [],
  }) : _entries = entries;

  factory _$WorkoutDraftImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkoutDraftImplFromJson(json);

  @override
  final String ownerId;
  @override
  @JsonKey()
  final String focus;
  @override
  final DateTime? scheduledAt;
  @override
  final String? notes;
  final List<WorkoutDraftEntry> _entries;
  @override
  @JsonKey()
  List<WorkoutDraftEntry> get entries {
    if (_entries is EqualUnmodifiableListView) return _entries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_entries);
  }

  @override
  String toString() {
    return 'WorkoutDraft(ownerId: $ownerId, focus: $focus, scheduledAt: $scheduledAt, notes: $notes, entries: $entries)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkoutDraftImpl &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            (identical(other.focus, focus) || other.focus == focus) &&
            (identical(other.scheduledAt, scheduledAt) ||
                other.scheduledAt == scheduledAt) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            const DeepCollectionEquality().equals(other._entries, _entries));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    ownerId,
    focus,
    scheduledAt,
    notes,
    const DeepCollectionEquality().hash(_entries),
  );

  /// Create a copy of WorkoutDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkoutDraftImplCopyWith<_$WorkoutDraftImpl> get copyWith =>
      __$$WorkoutDraftImplCopyWithImpl<_$WorkoutDraftImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkoutDraftImplToJson(this);
  }
}

abstract class _WorkoutDraft implements WorkoutDraft {
  const factory _WorkoutDraft({
    required final String ownerId,
    final String focus,
    final DateTime? scheduledAt,
    final String? notes,
    final List<WorkoutDraftEntry> entries,
  }) = _$WorkoutDraftImpl;

  factory _WorkoutDraft.fromJson(Map<String, dynamic> json) =
      _$WorkoutDraftImpl.fromJson;

  @override
  String get ownerId;
  @override
  String get focus;
  @override
  DateTime? get scheduledAt;
  @override
  String? get notes;
  @override
  List<WorkoutDraftEntry> get entries;

  /// Create a copy of WorkoutDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkoutDraftImplCopyWith<_$WorkoutDraftImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WorkoutDraftEntry _$WorkoutDraftEntryFromJson(Map<String, dynamic> json) {
  return _WorkoutDraftEntry.fromJson(json);
}

/// @nodoc
mixin _$WorkoutDraftEntry {
  Exercise get exercise => throw _privateConstructorUsedError;
  List<ExerciseSet> get sets => throw _privateConstructorUsedError;

  /// Serializes this WorkoutDraftEntry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkoutDraftEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkoutDraftEntryCopyWith<WorkoutDraftEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkoutDraftEntryCopyWith<$Res> {
  factory $WorkoutDraftEntryCopyWith(
    WorkoutDraftEntry value,
    $Res Function(WorkoutDraftEntry) then,
  ) = _$WorkoutDraftEntryCopyWithImpl<$Res, WorkoutDraftEntry>;
  @useResult
  $Res call({Exercise exercise, List<ExerciseSet> sets});

  $ExerciseCopyWith<$Res> get exercise;
}

/// @nodoc
class _$WorkoutDraftEntryCopyWithImpl<$Res, $Val extends WorkoutDraftEntry>
    implements $WorkoutDraftEntryCopyWith<$Res> {
  _$WorkoutDraftEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkoutDraftEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? exercise = null, Object? sets = null}) {
    return _then(
      _value.copyWith(
            exercise: null == exercise
                ? _value.exercise
                : exercise // ignore: cast_nullable_to_non_nullable
                      as Exercise,
            sets: null == sets
                ? _value.sets
                : sets // ignore: cast_nullable_to_non_nullable
                      as List<ExerciseSet>,
          )
          as $Val,
    );
  }

  /// Create a copy of WorkoutDraftEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ExerciseCopyWith<$Res> get exercise {
    return $ExerciseCopyWith<$Res>(_value.exercise, (value) {
      return _then(_value.copyWith(exercise: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WorkoutDraftEntryImplCopyWith<$Res>
    implements $WorkoutDraftEntryCopyWith<$Res> {
  factory _$$WorkoutDraftEntryImplCopyWith(
    _$WorkoutDraftEntryImpl value,
    $Res Function(_$WorkoutDraftEntryImpl) then,
  ) = __$$WorkoutDraftEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Exercise exercise, List<ExerciseSet> sets});

  @override
  $ExerciseCopyWith<$Res> get exercise;
}

/// @nodoc
class __$$WorkoutDraftEntryImplCopyWithImpl<$Res>
    extends _$WorkoutDraftEntryCopyWithImpl<$Res, _$WorkoutDraftEntryImpl>
    implements _$$WorkoutDraftEntryImplCopyWith<$Res> {
  __$$WorkoutDraftEntryImplCopyWithImpl(
    _$WorkoutDraftEntryImpl _value,
    $Res Function(_$WorkoutDraftEntryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkoutDraftEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? exercise = null, Object? sets = null}) {
    return _then(
      _$WorkoutDraftEntryImpl(
        exercise: null == exercise
            ? _value.exercise
            : exercise // ignore: cast_nullable_to_non_nullable
                  as Exercise,
        sets: null == sets
            ? _value._sets
            : sets // ignore: cast_nullable_to_non_nullable
                  as List<ExerciseSet>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkoutDraftEntryImpl implements _WorkoutDraftEntry {
  const _$WorkoutDraftEntryImpl({
    required this.exercise,
    final List<ExerciseSet> sets = const [],
  }) : _sets = sets;

  factory _$WorkoutDraftEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkoutDraftEntryImplFromJson(json);

  @override
  final Exercise exercise;
  final List<ExerciseSet> _sets;
  @override
  @JsonKey()
  List<ExerciseSet> get sets {
    if (_sets is EqualUnmodifiableListView) return _sets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sets);
  }

  @override
  String toString() {
    return 'WorkoutDraftEntry(exercise: $exercise, sets: $sets)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkoutDraftEntryImpl &&
            (identical(other.exercise, exercise) ||
                other.exercise == exercise) &&
            const DeepCollectionEquality().equals(other._sets, _sets));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    exercise,
    const DeepCollectionEquality().hash(_sets),
  );

  /// Create a copy of WorkoutDraftEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkoutDraftEntryImplCopyWith<_$WorkoutDraftEntryImpl> get copyWith =>
      __$$WorkoutDraftEntryImplCopyWithImpl<_$WorkoutDraftEntryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkoutDraftEntryImplToJson(this);
  }
}

abstract class _WorkoutDraftEntry implements WorkoutDraftEntry {
  const factory _WorkoutDraftEntry({
    required final Exercise exercise,
    final List<ExerciseSet> sets,
  }) = _$WorkoutDraftEntryImpl;

  factory _WorkoutDraftEntry.fromJson(Map<String, dynamic> json) =
      _$WorkoutDraftEntryImpl.fromJson;

  @override
  Exercise get exercise;
  @override
  List<ExerciseSet> get sets;

  /// Create a copy of WorkoutDraftEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkoutDraftEntryImplCopyWith<_$WorkoutDraftEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
