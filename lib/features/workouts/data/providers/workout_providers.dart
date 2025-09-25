import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/repositories/workout_repository.dart';
import '../workout_repository.dart';

final workoutRepositoryProvider = Provider<IWorkoutRepository>((ref) {
  return SupabaseWorkoutRepository();
});
