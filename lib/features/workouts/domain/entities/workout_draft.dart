import 'package:freezed_annotation/freezed_annotation.dart';
import 'exercise.dart';
import 'exercise_set.dart';

part 'workout_draft.freezed.dart';
part 'workout_draft.g.dart';

@freezed
class WorkoutDraft with _$WorkoutDraft {
  const factory WorkoutDraft({
    required String ownerId,
    @Default('') String focus,
    DateTime? scheduledAt,
    String? notes,
    @Default([]) List<WorkoutDraftEntry> entries,
  }) = _WorkoutDraft;

  factory WorkoutDraft.fromJson(Map<String, dynamic> json) => _$WorkoutDraftFromJson(json);
}

@freezed
class WorkoutDraftEntry with _$WorkoutDraftEntry {
  const factory WorkoutDraftEntry({
    required Exercise exercise,
    @Default([]) List<ExerciseSet> sets,
  }) = _WorkoutDraftEntry;

  factory WorkoutDraftEntry.fromJson(Map<String, dynamic> json) => _$WorkoutDraftEntryFromJson(json);
}
