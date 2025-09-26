import 'package:flutter_test/flutter_test.dart';

import 'package:fitness_app/core/constants/supabase_config.dart';
import 'package:fitness_app/features/auth/data/supabase_redirects.dart';

void main() {
  group('SupabaseConfig', () {
    test('uses placeholders when env vars are empty', () {
      expect(SupabaseConfig.supabaseUrl, 'YOUR_SUPABASE_URL');
      expect(SupabaseConfig.supabaseAnonKey, 'YOUR_SUPABASE_ANON_KEY');
      expect(SupabaseConfig.usingPlaceholders, isTrue);
      expect(SupabaseConfig.effectiveUrl, SupabaseConfig.localSupabaseUrl);
      expect(SupabaseConfig.effectiveAnonKey, SupabaseConfig.localSupabaseAnonKey);
    });
  });

  group('SupabaseAuthRedirects', () {
    test('falls back to default confirmation url when env is empty', () {
      expect(
        SupabaseAuthRedirects.confirmationUrl,
        'io.supabase.fitnessapp://login-callback/',
      );
    });
  });
}
