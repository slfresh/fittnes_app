import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:fitness_app/features/auth/data/auth_repository.dart';
import 'package:fitness_app/features/auth/data/supabase_redirects.dart';

class _MockSupabaseClient extends Mock implements SupabaseClient {}

class _MockGoTrueClient extends Mock implements GoTrueClient {}

class _FakeAuthResponse extends Fake implements AuthResponse {}

void main() {
  setUpAll(() {
    registerFallbackValue(OAuthProvider.google);
  });

  late _MockSupabaseClient mockClient;
  late _MockGoTrueClient mockAuth;
  late SupabaseAuthRepository repository;

  setUp(() {
    mockClient = _MockSupabaseClient();
    mockAuth = _MockGoTrueClient();

    when(() => mockClient.auth).thenReturn(mockAuth);

    repository = SupabaseAuthRepository(client: mockClient);
  });

  group('signInWithEmail', () {
    test('delegates to Supabase auth', () async {
      final response = _FakeAuthResponse();
      when(
        () => mockAuth.signInWithPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => response);

      final result = await repository.signInWithEmail(
        email: 'test@example.com',
        password: 'secret',
      );

      expect(result, response);
      verify(
        () => mockAuth.signInWithPassword(
          email: 'test@example.com',
          password: 'secret',
        ),
      ).called(1);
    });
  });

  group('signUp', () {
    test('passes confirmation redirect url', () async {
      when(
        () => mockAuth.signUp(
          email: any(named: 'email'),
          password: any(named: 'password'),
          emailRedirectTo: any(named: 'emailRedirectTo'),
        ),
      ).thenAnswer((_) async => _FakeAuthResponse());

      await repository.signUp(email: 'user@fit.com', password: 'pass123');

      verify(
        () => mockAuth.signUp(
          email: 'user@fit.com',
          password: 'pass123',
          emailRedirectTo: SupabaseAuthRedirects.confirmationUrl,
        ),
      ).called(1);
    });
  });

  group('signOut', () {
    test('delegates to auth signOut', () async {
      when(() => mockAuth.signOut()).thenAnswer((_) async {});

      await repository.signOut();

      verify(() => mockAuth.signOut()).called(1);
    });
  });

  group('resetPassword', () {
    test('calls resetPasswordForEmail', () async {
      when(() => mockAuth.resetPasswordForEmail(any())).thenAnswer((_) async {});

      await repository.resetPassword('user@fit.com');

      verify(() => mockAuth.resetPasswordForEmail('user@fit.com')).called(1);
    });
  });
}
