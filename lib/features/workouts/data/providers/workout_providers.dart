import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart' as legacy;
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/exercise.dart';
import '../../domain/entities/exercise_set.dart';
import '../../domain/entities/workout_draft.dart';
import '../../domain/repositories/workout_repository.dart';
import '../workout_repository.dart';

final workoutRepositoryProvider = Provider<IWorkoutRepository>((ref) {
  return SupabaseWorkoutRepository();
});

final availableExercisesProvider =
    FutureProvider.autoDispose<List<Exercise>>((ref) async {
  final repository = ref.watch(workoutRepositoryProvider);
  return repository.getAllExercises();
});

final workoutDraftControllerProvider =
    legacy.StateNotifierProvider.autoDispose<WorkoutDraftController, WorkoutDraft>((ref) {
  final user = Supabase.instance.client.auth.currentUser;
  return WorkoutDraftController(ownerId: user?.id ?? 'anonymous');
});

class WorkoutDraftController extends legacy.StateNotifier<WorkoutDraft> {
  WorkoutDraftController({required String ownerId}) : super(WorkoutDraft(ownerId: ownerId));

  void resetDraft() {
    state = WorkoutDraft(ownerId: state.ownerId);
  }

  void updateFocus(String focus) {
    state = state.copyWith(focus: focus);
  }

  void updateNotes(String? notes) {
    final normalized = (notes == null || notes.trim().isEmpty) ? null : notes.trim();
    state = state.copyWith(notes: normalized);
  }

  void scheduleAt(DateTime? dateTime) {
    state = state.copyWith(scheduledAt: dateTime);
  }

  void addExercise(Exercise exercise) {
    if (state.entries.any((entry) => entry.exercise.id == exercise.id)) return;
    state = state.copyWith(
      entries: [
        ...state.entries,
        WorkoutDraftEntry(exercise: exercise),
      ],
    );
  }

  void removeExercise(int exerciseId) {
    state = state.copyWith(
      entries: state.entries.where((entry) => entry.exercise.id != exerciseId).toList(),
    );
  }

  void addSet(int exerciseId, ExerciseSet set) {
    state = state.copyWith(
      entries: state.entries.map((entry) {
        if (entry.exercise.id == exerciseId) {
          final normalized = set.copyWith(setNumber: entry.sets.length + 1);
          return entry.copyWith(sets: [...entry.sets, normalized]);
        }
        return entry;
      }).toList(),
    );
  }

  void updateSet(int exerciseId, int setIndex, ExerciseSet set) {
    state = state.copyWith(
      entries: state.entries.map((entry) {
        if (entry.exercise.id == exerciseId && setIndex < entry.sets.length) {
          final updatedSets = [...entry.sets];
          updatedSets[setIndex] = set.copyWith(setNumber: setIndex + 1);
          return entry.copyWith(sets: updatedSets);
        }
        return entry;
      }).toList(),
    );
  }

  void removeSet(int exerciseId, int setIndex) {
    state = state.copyWith(
      entries: state.entries.map((entry) {
        if (entry.exercise.id == exerciseId && setIndex < entry.sets.length) {
          final updatedSets = [...entry.sets]..removeAt(setIndex);
          final renumbered = [
            for (var i = 0; i < updatedSets.length; i++)
              updatedSets[i].copyWith(setNumber: i + 1),
          ];
          return entry.copyWith(sets: renumbered);
        }
        return entry;
      }).toList(),
    );
  }

  void updateSetMetrics({
    required int exerciseId,
    required int setIndex,
    double? weightKg,
    int? reps,
    int? durationSeconds,
    String? notes,
  }) {
    if (setIndex < 0) return;

    state = state.copyWith(
      entries: state.entries.map((entry) {
        if (entry.exercise.id == exerciseId && setIndex < entry.sets.length) {
          final current = entry.sets[setIndex];
          final updated = current.copyWith(
            weightKg: weightKg ?? current.weightKg,
            reps: reps ?? current.reps,
            durationSeconds: durationSeconds ?? current.durationSeconds,
            notes: notes ?? current.notes,
          );
          final updatedSets = [...entry.sets];
          updatedSets[setIndex] = updated;
          return entry.copyWith(sets: updatedSets);
        }
        return entry;
      }).toList(),
    );
  }
}
