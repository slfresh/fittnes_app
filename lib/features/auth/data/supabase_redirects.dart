class SupabaseAuthRedirects {
  static const String _envConfirmationUrl =
      String.fromEnvironment('SUPABASE_REDIRECT_URL');

  /// Fallback deep link used during development.
  /// Update this to match the redirect configured in Supabase Auth settings.
  static const String _defaultConfirmationUrl =
      'io.supabase.fitnessapp://login-callback/';

  static String get confirmationUrl => _envConfirmationUrl.isNotEmpty
      ? _envConfirmationUrl
      : _defaultConfirmationUrl;
}

