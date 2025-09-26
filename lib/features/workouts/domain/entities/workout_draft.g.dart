// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_draft.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorkoutDraftImpl _$$WorkoutDraftImplFromJson(Map<String, dynamic> json) =>
    _$WorkoutDraftImpl(
      ownerId: json['ownerId'] as String,
      focus: json['focus'] as String? ?? '',
      scheduledAt: json['scheduledAt'] == null
          ? null
          : DateTime.parse(json['scheduledAt'] as String),
      notes: json['notes'] as String?,
      entries:
          (json['entries'] as List<dynamic>?)
              ?.map(
                (e) => WorkoutDraftEntry.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$WorkoutDraftImplToJson(_$WorkoutDraftImpl instance) =>
    <String, dynamic>{
      'ownerId': instance.ownerId,
      'focus': instance.focus,
      'scheduledAt': instance.scheduledAt?.toIso8601String(),
      'notes': instance.notes,
      'entries': instance.entries,
    };

_$WorkoutDraftEntryImpl _$$WorkoutDraftEntryImplFromJson(
  Map<String, dynamic> json,
) => _$WorkoutDraftEntryImpl(
  exercise: Exercise.fromJson(json['exercise'] as Map<String, dynamic>),
  sets:
      (json['sets'] as List<dynamic>?)
          ?.map((e) => ExerciseSet.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$WorkoutDraftEntryImplToJson(
  _$WorkoutDraftEntryImpl instance,
) => <String, dynamic>{'exercise': instance.exercise, 'sets': instance.sets};
