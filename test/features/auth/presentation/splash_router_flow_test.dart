import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:fitness_app/core/navigation/router.dart';
import 'package:fitness_app/features/auth/data/providers/auth_providers.dart';
import 'package:fitness_app/features/auth/presentation/screens/login_screen.dart';
import 'package:fitness_app/features/auth/presentation/screens/splash_screen.dart';
import 'package:fitness_app/features/workouts/presentation/screens/home_screen.dart';

Future<void> _pumpWithAuthStream(
  WidgetTester tester,
  Stream<User?> authStream,
) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authStateProvider.overrideWith((_) => authStream),
      ],
      child: Consumer(
        builder: (context, ref, _) {
          final router = ref.watch(routerProvider);
          return MaterialApp.router(routerConfig: router);
        },
      ),
    ),
  );
  await tester.pump();
}

void main() {
  testWidgets('SplashScreen stays while auth stream loading', (tester) async {
    final controller = StreamController<User?>();

    await _pumpWithAuthStream(tester, controller.stream);

    expect(find.byType(SplashScreen), findsOneWidget);

    await controller.close();
  });

  testWidgets('Redirects to login when auth stream emits null', (tester) async {
    await _pumpWithAuthStream(tester, Stream<User?>.value(null));

    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
  });

  testWidgets('Redirects to home when auth stream emits user', (tester) async {
    final user = User(
      id: 'user-123',
      appMetadata: const {},
      userMetadata: const {},
      aud: 'authenticated',
      createdAt: DateTime.now().toIso8601String(),
      email: 'test@example.com',
    );

    await _pumpWithAuthStream(tester, Stream<User?>.value(user));

    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
  });
}
