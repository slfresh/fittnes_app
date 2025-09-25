import '../entities/workout.dart';
import '../entities/exercise.dart';
import '../entities/workout_exercise.dart';
import '../entities/exercise_set.dart';

abstract class IWorkoutRepository {
  /// Get all workouts for a user
  Future<List<Workout>> getWorkoutsForUser(String userId);
  
  /// Get a specific workout by ID
  Future<Workout?> getWorkoutById(int workoutId);
  
  /// Create a new workout
  Future<Workout> createWorkout(Workout workout);
  
  /// Update an existing workout
  Future<Workout> updateWorkout(Workout workout);
  
  /// Delete a workout
  Future<void> deleteWorkout(int workoutId);
  
  /// Get all available exercises
  Future<List<Exercise>> getAllExercises();
  
  /// Get exercises for a specific workout
  Future<List<WorkoutExercise>> getWorkoutExercises(int workoutId);
  
  /// Add an exercise to a workout
  Future<WorkoutExercise> addExerciseToWorkout(WorkoutExercise workoutExercise);
  
  /// Remove an exercise from a workout
  Future<void> removeExerciseFromWorkout(int workoutExerciseId);
  
  /// Get sets for a specific workout exercise
  Future<List<ExerciseSet>> getExerciseSets(int workoutExerciseId);
  
  /// Add a set to a workout exercise
  Future<ExerciseSet> addExerciseSet(ExerciseSet exerciseSet);
  
  /// Update an existing set
  Future<ExerciseSet> updateExerciseSet(ExerciseSet exerciseSet);
  
  /// Delete a set
  Future<void> deleteExerciseSet(int setId);
}
