import 'package:supabase_flutter/supabase_flutter.dart';
import '../../auth/domain/repositories/auth_repository.dart';
import './supabase_redirects.dart';

class SupabaseAuthRepository implements IAuthRepository {
  SupabaseAuthRepository({SupabaseClient? client})
      : _client = client;

  SupabaseClient? _client;

  @override
  Stream<User?> getAuthStateStream() =>
      _instance.auth.onAuthStateChange.map((data) => data.session?.user);

  @override
  User? getCurrentUser() => _instance.auth.currentUser;

  @override
  Future<AuthResponse> signInWithEmail({
    required String email,
    required String password,
  }) =>
      _instance.auth.signInWithPassword(
        email: email,
        password: password,
      );

  @override
  Future<AuthResponse> signUp({
    required String email,
    required String password,
  }) async {
    return _instance.auth.signUp(
      email: email,
      password: password,
      emailRedirectTo: SupabaseAuthRedirects.confirmationUrl,
    );
  }

  @override
  Future<bool> signInWithGoogle() {
    return _instance.auth.signInWithOAuth(
      OAuthProvider.google,
      redirectTo: SupabaseAuthRedirects.confirmationUrl,
    );
  }

  @override
  Future<void> signOut() async {
    await _instance.auth.signOut();
  }

  @override
  Future<void> resetPassword(String email) async {
    await _instance.auth.resetPasswordForEmail(email);
  }

  SupabaseClient get _instance => _client ?? Supabase.instance.client;
}
