import 'package:supabase_flutter/supabase_flutter.dart';
import '../../auth/domain/repositories/auth_repository.dart';
import './supabase_redirects.dart';

class SupabaseAuthRepository implements IAuthRepository {
  final SupabaseClient _client = Supabase.instance.client;

  @override
  Stream<User?> getAuthStateStream() =>
      _client.auth.onAuthStateChange.map((data) => data.session?.user);

  @override
  User? getCurrentUser() => _client.auth.currentUser;

  @override
  Future<AuthResponse> signInWithEmail({
    required String email,
    required String password,
  }) =>
      _client.auth.signInWithPassword(
        email: email,
        password: password,
      );

  @override
  Future<AuthResponse> signUp({
    required String email,
    required String password,
  }) async {
    return _client.auth.signUp(
      email: email,
      password: password,
      emailRedirectTo: SupabaseAuthRedirects.confirmationUrl,
    );
  }

  @override
  Future<bool> signInWithGoogle() {
    return _client.auth.signInWithOAuth(
      OAuthProvider.google,
      redirectTo: SupabaseAuthRedirects.confirmationUrl,
    );
  }

  @override
  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  @override
  Future<void> resetPassword(String email) async {
    await _client.auth.resetPasswordForEmail(email);
  }
}
