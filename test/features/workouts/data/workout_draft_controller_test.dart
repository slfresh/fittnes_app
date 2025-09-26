import 'package:flutter_test/flutter_test.dart';
import 'package:fitness_app/features/workouts/data/providers/workout_providers.dart';
import 'package:fitness_app/features/workouts/domain/entities/exercise.dart';
import 'package:fitness_app/features/workouts/domain/entities/exercise_set.dart';
import 'package:fitness_app/features/workouts/domain/entities/workout_draft.dart';

void main() {
  group('WorkoutDraftController', () {
    late WorkoutDraftController controller;
    final exerciseA = Exercise(id: 1, name: 'Bench Press', muscleGroup: 'Chest');
    final exerciseB = Exercise(id: 2, name: 'Squat', muscleGroup: 'Legs');

    setUp(() {
      controller = WorkoutDraftController(ownerId: 'tester');
    });

    test('initial state has owner id and empty draft', () {
      expect(
        controller.state,
        equals(const WorkoutDraft(ownerId: 'tester')),
      );
    });

    test('adds a new exercise to the draft', () {
      controller.addExercise(exerciseA);

      expect(controller.state.entries.length, 1);
      expect(controller.state.entries.first.exercise, exerciseA);
    });

    test('ignores duplicate exercises', () {
      controller
        ..addExercise(exerciseA)
        ..addExercise(exerciseA);

      expect(controller.state.entries.length, 1);
    });

    test('removes an exercise from the draft', () {
      controller
        ..addExercise(exerciseA)
        ..addExercise(exerciseB);

      controller.removeExercise(exerciseA.id);

      expect(controller.state.entries.length, 1);
      expect(controller.state.entries.first.exercise, exerciseB);
    });

    test('adds sets and keeps numbering sequential', () {
      controller.addExercise(exerciseA);

      controller.addSet(
        exerciseA.id,
        ExerciseSet(
          id: 1,
          workoutExerciseId: exerciseA.id,
          setNumber: 1,
          reps: 10,
        ),
      );

      controller.addSet(
        exerciseA.id,
        ExerciseSet(
          id: 2,
          workoutExerciseId: exerciseA.id,
          setNumber: 1,
          reps: 12,
        ),
      );

      final sets = controller.state.entries.first.sets;
      expect(sets.length, 2);
      expect(sets[0].setNumber, 1);
      expect(sets[1].setNumber, 2);
    });

    test('removing a set renumbers remaining sets', () {
      controller.addExercise(exerciseA);

      controller.addSet(
        exerciseA.id,
        ExerciseSet(
          id: 1,
          workoutExerciseId: exerciseA.id,
          setNumber: 1,
          reps: 10,
        ),
      );
      controller.addSet(
        exerciseA.id,
        ExerciseSet(
          id: 2,
          workoutExerciseId: exerciseA.id,
          setNumber: 1,
          reps: 12,
        ),
      );

      controller.removeSet(exerciseA.id, 0);

      final sets = controller.state.entries.first.sets;
      expect(sets.length, 1);
      expect(sets.first.setNumber, 1);
    });

    test('updateSet replaces content at index', () {
      controller.addExercise(exerciseA);
      controller.addSet(
        exerciseA.id,
        ExerciseSet(
          id: 1,
          workoutExerciseId: exerciseA.id,
          setNumber: 1,
          reps: 8,
        ),
      );

      controller.updateSet(
        exerciseA.id,
        0,
        ExerciseSet(
          id: 1,
          workoutExerciseId: exerciseA.id,
          setNumber: 1,
          reps: 15,
          weightKg: 100,
        ),
      );

      final updated = controller.state.entries.first.sets.first;
      expect(updated.reps, 15);
      expect(updated.weightKg, 100);
    });

    test('updateSetMetrics updates existing set values', () {
      controller.addExercise(exerciseA);
      controller.addSet(
        exerciseA.id,
        ExerciseSet(
          id: 1,
          workoutExerciseId: exerciseA.id,
          setNumber: 1,
          reps: 8,
        ),
      );

      controller.updateSetMetrics(
        exerciseId: exerciseA.id,
        setIndex: 0,
        weightKg: 60,
        reps: 10,
        durationSeconds: 45,
        notes: 'Felt strong',
      );

      final updated = controller.state.entries.first.sets.first;
      expect(updated.weightKg, 60);
      expect(updated.reps, 10);
      expect(updated.durationSeconds, 45);
      expect(updated.notes, 'Felt strong');
    });

    test('scheduleAt updates and clears scheduled date', () {
      final date = DateTime(2025, 1, 1, 9, 30);

      controller.scheduleAt(date);

      expect(controller.state.scheduledAt, date);

      controller.scheduleAt(null);

      expect(controller.state.scheduledAt, isNull);
    });

    test('updateNotes stores null when empty', () {
      controller.updateNotes('Big pump day');
      expect(controller.state.notes, 'Big pump day');

      controller.updateNotes('   ');
      expect(controller.state.notes, isNull);
    });

    test('resetDraft clears everything except ownerId', () {
      controller
        ..addExercise(exerciseA)
        ..scheduleAt(DateTime.now())
        ..updateFocus('Upper body')
        ..updateNotes('Go hard');

      controller.resetDraft();

      expect(controller.state.ownerId, 'tester');
      expect(controller.state.focus, isEmpty);
      expect(controller.state.entries, isEmpty);
      expect(controller.state.scheduledAt, isNull);
      expect(controller.state.notes, isNull);
    });
  });
}

