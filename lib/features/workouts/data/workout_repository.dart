import 'package:supabase_flutter/supabase_flutter.dart';
import '../../workouts/domain/repositories/workout_repository.dart';
import '../../workouts/domain/entities/workout.dart';
import '../../workouts/domain/entities/exercise.dart';
import '../../workouts/domain/entities/workout_exercise.dart';
import '../../workouts/domain/entities/exercise_set.dart';

class SupabaseWorkoutRepository implements IWorkoutRepository {
  final SupabaseClient _client = Supabase.instance.client;

  @override
  Future<List<Workout>> getWorkoutsForUser(String userId) async {
    final response = await _client
        .from('workouts')
        .select()
        .eq('user_id', userId)
        .order('workout_date', ascending: false);

    return (response as List)
        .map((json) => Workout.fromJson(json))
        .toList();
  }

  @override
  Future<Workout?> getWorkoutById(int workoutId) async {
    final response = await _client
        .from('workouts')
        .select()
        .eq('id', workoutId)
        .single();

    return Workout.fromJson(response);
  }

  @override
  Future<Workout> createWorkout(Workout workout) async {
    final response = await _client
        .from('workouts')
        .insert(workout.toJson())
        .select()
        .single();

    return Workout.fromJson(response);
  }

  @override
  Future<Workout> updateWorkout(Workout workout) async {
    final response = await _client
        .from('workouts')
        .update(workout.toJson())
        .eq('id', workout.id)
        .select()
        .single();

    return Workout.fromJson(response);
  }

  @override
  Future<void> deleteWorkout(int workoutId) async {
    await _client
        .from('workouts')
        .delete()
        .eq('id', workoutId);
  }

  @override
  Future<List<Exercise>> getAllExercises() async {
    final response = await _client
        .from('exercises')
        .select()
        .order('name');

    return (response as List)
        .map((json) => Exercise.fromJson(json))
        .toList();
  }

  @override
  Future<List<WorkoutExercise>> getWorkoutExercises(int workoutId) async {
    final response = await _client
        .from('workout_exercises')
        .select()
        .eq('workout_id', workoutId)
        .order('order');

    return (response as List)
        .map((json) => WorkoutExercise.fromJson(json))
        .toList();
  }

  @override
  Future<WorkoutExercise> addExerciseToWorkout(WorkoutExercise workoutExercise) async {
    final response = await _client
        .from('workout_exercises')
        .insert(workoutExercise.toJson())
        .select()
        .single();

    return WorkoutExercise.fromJson(response);
  }

  @override
  Future<void> removeExerciseFromWorkout(int workoutExerciseId) async {
    await _client
        .from('workout_exercises')
        .delete()
        .eq('id', workoutExerciseId);
  }

  @override
  Future<List<ExerciseSet>> getExerciseSets(int workoutExerciseId) async {
    final response = await _client
        .from('exercise_sets')
        .select()
        .eq('workout_exercise_id', workoutExerciseId)
        .order('set_number');

    return (response as List)
        .map((json) => ExerciseSet.fromJson(json))
        .toList();
  }

  @override
  Future<ExerciseSet> addExerciseSet(ExerciseSet exerciseSet) async {
    final response = await _client
        .from('exercise_sets')
        .insert(exerciseSet.toJson())
        .select()
        .single();

    return ExerciseSet.fromJson(response);
  }

  @override
  Future<ExerciseSet> updateExerciseSet(ExerciseSet exerciseSet) async {
    final response = await _client
        .from('exercise_sets')
        .update(exerciseSet.toJson())
        .eq('id', exerciseSet.id)
        .select()
        .single();

    return ExerciseSet.fromJson(response);
  }

  @override
  Future<void> deleteExerciseSet(int setId) async {
    await _client
        .from('exercise_sets')
        .delete()
        .eq('id', setId);
  }
}
