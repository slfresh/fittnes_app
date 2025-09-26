import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/foundation.dart';
import 'core/constants/supabase_config.dart';
import 'core/navigation/router.dart';
import 'core/theme/app_theme.dart';

void main({bool disableSupabase = false}) async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!disableSupabase && !kIsWeb) {
    await Supabase.initialize(
      url: SupabaseConfig.effectiveUrl,
      anonKey: SupabaseConfig.effectiveAnonKey,
    );
  }
  runApp(
    const ProviderScope(
      child: FitnessApp(),
    ),
  );
}

class FitnessApp extends ConsumerWidget {
  const FitnessApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final theme = buildAppTheme();
    
    return MaterialApp.router(
      title: 'Fitness App',
      theme: theme,
      darkTheme: theme,
      themeMode: ThemeMode.dark,
      routerConfig: router,
    );
  }
}

