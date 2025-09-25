class SupabaseConfig {
  // Environment variables provided via --dart-define-from-file or --dart-define
  static const String _envSupabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const String _envSupabaseAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  // Placeholder values used when no environment variables are supplied
  static const String _placeholderUrl = 'YOUR_SUPABASE_URL';
  static const String _placeholderAnonKey = 'YOUR_SUPABASE_ANON_KEY';

  // Local development defaults (Supabase CLI)
  static const String localSupabaseUrl = 'http://localhost:54321';
  static const String localSupabaseAnonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZS1kZW1vIiwicm9sZSI6ImFub24iLCJleHAiOjE5ODM4MTI5OTZ9.CRXP1A7WOeoJeXxjNni43kdQwgnWNReilDMblYTn_I0';

  static String get supabaseUrl {
    if (_envSupabaseUrl.isNotEmpty) return _envSupabaseUrl;
    return _placeholderUrl;
  }

  static String get supabaseAnonKey {
    if (_envSupabaseAnonKey.isNotEmpty) return _envSupabaseAnonKey;
    return _placeholderAnonKey;
  }

  static bool get usingPlaceholders =>
      supabaseUrl == _placeholderUrl || supabaseAnonKey == _placeholderAnonKey;

  static bool get isLocalDevelopment => supabaseUrl == localSupabaseUrl;

  static String get effectiveUrl => usingPlaceholders ? localSupabaseUrl : supabaseUrl;
  static String get effectiveAnonKey => usingPlaceholders ? localSupabaseAnonKey : supabaseAnonKey;
}