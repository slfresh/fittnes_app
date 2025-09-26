import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:fitness_app/core/navigation/router.dart';

class _FakeUser {}

void main() {
  group('resolveAuthRedirect', () {
    test('returns null on splash regardless of auth state', () {
      expect(
        resolveAuthRedirect(
          authState: const AsyncValue.loading(),
          matchedLocation: '/splash',
        ),
        isNull,
      );

      expect(
        resolveAuthRedirect(
          authState: AsyncValue.data(_FakeUser()),
          matchedLocation: '/splash',
        ),
        isNull,
      );
    });

    test('redirects unauthenticated users to /login', () {
      expect(
        resolveAuthRedirect(
          authState: const AsyncValue.data(null),
          matchedLocation: '/home',
        ),
        '/login',
      );
    });

    test('keeps unauthenticated users on login', () {
      expect(
        resolveAuthRedirect(
          authState: const AsyncValue.data(null),
          matchedLocation: '/login',
        ),
        isNull,
      );
    });

    test('redirects authenticated users away from /login', () {
      expect(
        resolveAuthRedirect(
          authState: AsyncValue.data(_FakeUser()),
          matchedLocation: '/login',
        ),
        '/home',
      );
    });

    test('keeps authenticated users on protected routes', () {
      expect(
        resolveAuthRedirect(
          authState: AsyncValue.data(_FakeUser()),
          matchedLocation: '/home',
        ),
        isNull,
      );
    });
  });
}
