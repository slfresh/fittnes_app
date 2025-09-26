import 'package:fitness_app/features/auth/data/providers/auth_providers.dart';
import 'package:fitness_app/features/workouts/data/providers/workout_providers.dart';
import 'package:fitness_app/features/workouts/domain/entities/exercise.dart';
import 'package:fitness_app/features/workouts/presentation/screens/workout_builder_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/fakes.dart';

Future<void> _pumpBuilder(WidgetTester tester) async {
  final overrides = [
    authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
    availableExercisesProvider.overrideWith((ref) async => [
          Exercise(id: 1, name: 'Bench Press', muscleGroup: 'Chest'),
          Exercise(id: 2, name: 'Deadlift', muscleGroup: 'Back'),
        ]),
  ];

  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: const MaterialApp(home: WorkoutBuilderScreen()),
    ),
  );

  await tester.ensureVisible(find.text('Add exercise'));
  await tester.pumpAndSettle();

  await tester.tap(find.text('Add exercise'));
  await tester.pumpAndSettle();

  await tester.tap(find.text('Bench Press').first);
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() async {
    await ensureSupabaseInitializedForTests();
  });

  testWidgets('Workout builder flow: add exercise, add set', (tester) async {
    await _pumpBuilder(tester);

    expect(find.text('Bench Press'), findsWidgets);

    await tester.ensureVisible(find.text('Add first set'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add first set'));
    await tester.pumpAndSettle();

    expect(find.text('Set 1'), findsOneWidget);
  });

  testWidgets('Workout builder flow: edit set updates summary', (tester) async {
    await _pumpBuilder(tester);

    await tester.ensureVisible(find.text('Add first set'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add first set'));
    await tester.pumpAndSettle();

    expect(find.text('Set 1'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.edit_rounded).first);
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Weight (kg)'),
      '50',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Reps'),
      '12',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Duration (sec)'),
      '90',
    );

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.textContaining('50'), findsOneWidget);
    expect(find.textContaining('12 reps'), findsOneWidget);
  });
}
