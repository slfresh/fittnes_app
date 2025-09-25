import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/repositories/auth_repository.dart';
import '../auth_repository.dart';

final authRepositoryProvider = Provider<IAuthRepository>((ref) {
  return SupabaseAuthRepository();
});

// Real auth state provider using Supabase auth stream
final authStateProvider = StreamProvider<User?>((ref) {
  try {
    final authRepository = ref.watch(authRepositoryProvider);
    return authRepository.getAuthStateStream();
  } catch (e) {
    debugPrint('Error in auth state provider: $e');
    // Return a stream that emits null if there's an error
    return Stream.value(null);
  }
});
