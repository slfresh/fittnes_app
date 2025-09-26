import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/auth/data/providers/auth_providers.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/workouts/presentation/screens/home_screen.dart';
import '../../features/workouts/presentation/screens/workout_builder_screen.dart';

String? resolveAuthRedirect({
  required AsyncValue authState,
  required String matchedLocation,
}) {
  final isLoggedIn = authState.asData?.value != null;
  final isLoggingIn = matchedLocation == '/login';
  final isSplash = matchedLocation == '/splash';

  if (isSplash) return null;
  if (!isLoggedIn && !isLoggingIn) return '/login';
  if (isLoggedIn && isLoggingIn) return '/home';
  return null;
}

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/workout-builder',
        builder: (context, state) => const WorkoutBuilderScreen(),
      ),
    ],
    redirect: (context, state) => resolveAuthRedirect(
      authState: authState,
      matchedLocation: state.matchedLocation,
    ),
  );
});
