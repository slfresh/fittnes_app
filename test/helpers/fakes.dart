import 'package:fitness_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class FakeAuthRepository implements IAuthRepository {
  @override
  Stream<User?> getAuthStateStream() => Stream<User?>.value(null);

  @override
  User? getCurrentUser() => null;

  @override
  Future<AuthResponse> signInWithEmail({required String email, required String password}) async =>
      AuthResponse(session: null, user: null);

  @override
  Future<AuthResponse> signUp({required String email, required String password}) async =>
      AuthResponse(session: null, user: null);

  @override
  Future<bool> signInWithGoogle() async => false;

  @override
  Future<void> signOut() async {}

  @override
  Future<void> resetPassword(String email) async {}
}

class _InMemoryStorage extends GotrueAsyncStorage {
  final Map<String, String> _store = {};

  @override
  Future<String?> getItem({required String key}) async => _store[key];

  @override
  Future<void> removeItem({required String key}) async => _store.remove(key);

  @override
  Future<void> setItem({required String key, required String value}) async => _store[key] = value;
}

class _InMemoryLocalStorage extends LocalStorage {
  final Map<String, String> _store = {};

  @override
  Future<void> initialize() async {}

  @override
  Future<bool> hasAccessToken() async => _store.containsKey(_key);

  @override
  Future<String?> accessToken() async => _store[_key];

  @override
  Future<void> removePersistedSession() async => _store.remove(_key);

  @override
  Future<void> persistSession(String persistSessionString) async => _store[_key] = persistSessionString;

  static const _key = 'test-session';
}

bool _supabaseInitialized = false;

Future<void> ensureSupabaseInitializedForTests() async {
  if (_supabaseInitialized) return;
  _supabaseInitialized = true;
  final asyncStorage = _InMemoryStorage();
  final localStorage = _InMemoryLocalStorage();
  await Supabase.initialize(
    url: 'https://test.supabase.co',
    anonKey: 'test-anon-key',
    realtimeClientOptions: const RealtimeClientOptions(),
    authOptions: FlutterAuthClientOptions(
      pkceAsyncStorage: asyncStorage,
      localStorage: localStorage,
    ),
  );
}
