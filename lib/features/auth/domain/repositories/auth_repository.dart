import 'package:supabase_flutter/supabase_flutter.dart';

abstract class IAuthRepository {
  /// Get the current authentication state stream
  Stream<User?> getAuthStateStream();
  
  /// Get the current user
  User? getCurrentUser();
  
  /// Sign in with email and password
  Future<AuthResponse> signInWithEmail({
    required String email,
    required String password,
  });
  
  /// Sign up with email and password
  Future<AuthResponse> signUp({
    required String email,
    required String password,
  });
  
  /// Sign in with Google OAuth
  Future<bool> signInWithGoogle();
  
  /// Sign out the current user
  Future<void> signOut();
  
  /// Reset password
  Future<void> resetPassword(String email);
}
