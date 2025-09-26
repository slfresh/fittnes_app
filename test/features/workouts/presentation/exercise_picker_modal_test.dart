import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fitness_app/core/theme/app_theme.dart';
import 'package:fitness_app/features/workouts/presentation/screens/workout_builder_screen.dart';
import 'package:fitness_app/features/workouts/domain/entities/exercise.dart';
import 'package:fitness_app/features/workouts/domain/entities/workout_draft.dart';

void main() {
  Widget buildModal({required List<WorkoutDraftEntry> entries, required void Function(Exercise) onSelect}) {
    final exercises = [
      Exercise(id: 1, name: 'Bench Press', muscleGroup: 'Chest'),
      Exercise(id: 2, name: 'Deadlift', muscleGroup: 'Back'),
    ];

    return MaterialApp(
      theme: buildAppTheme(),
      home: Scaffold(
        body: ExercisePickerModal(
          exercises: exercises,
          currentDraftEntries: entries,
          onExerciseSelected: onSelect,
        ),
      ),
    );
  }

  testWidgets('renders exercises and allows selecting a new one', (tester) async {
    Exercise? selected;

    await tester.pumpWidget(
      buildModal(
        entries: [],
        onSelect: (exercise) => selected = exercise,
      ),
    );

    expect(find.text('Bench Press'), findsOneWidget);
    expect(find.text('Deadlift'), findsOneWidget);

    await tester.tap(find.text('Bench Press'));
    await tester.pumpAndSettle();

    expect(selected?.name, 'Bench Press');
  });

  testWidgets('disables already added exercises', (tester) async {
    final existingEntry = WorkoutDraftEntry(
      exercise: Exercise(id: 1, name: 'Bench Press', muscleGroup: 'Chest'),
    );

    var selectedCalled = false;

    await tester.pumpWidget(
      buildModal(
        entries: [existingEntry],
        onSelect: (_) => selectedCalled = true,
      ),
    );

    final benchTile = find.text('Bench Press');
    expect(benchTile, findsOneWidget);

    await tester.tap(benchTile);
    await tester.pumpAndSettle();

    expect(selectedCalled, isFalse);
  });
}
