import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/constants/supabase_config.dart';
import 'core/navigation/router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    // Initialize Supabase with proper error handling
    await Supabase.initialize(
      url: SupabaseConfig.effectiveUrl,
      anonKey: SupabaseConfig.effectiveAnonKey,
    );

    if (SupabaseConfig.usingPlaceholders) {
      debugPrint('⚠️ Supabase credentials missing; falling back to local defaults');
    } else if (SupabaseConfig.isLocalDevelopment) {
      debugPrint('🚀 Using local Supabase development server');
    } else {
      debugPrint('🚀 Connected to Supabase project');
    }
  } catch (e) {
    debugPrint('❌ Failed to initialize Supabase: $e');
    debugPrint('💡 Provide SUPABASE_URL and SUPABASE_ANON_KEY via --dart-define or .env file');
    // Continue running the app even if Supabase fails to initialize
    // This allows the app to show helpful error messages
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
    
    return MaterialApp.router(
      title: 'Fitness App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      routerConfig: router,
    );
  }
}

