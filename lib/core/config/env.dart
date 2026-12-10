/// Build-time settings, passed with
/// `flutter run --dart-define-from-file=env/dev.json` (see env/example.json).
///
/// Only public values belong here. The Supabase publishable key is safe in
/// the app because every private table is protected by RLS. Secret keys,
/// the service_role key and AI provider keys stay in Edge Functions.
abstract final class Env {
  static const revenueCatIosKey = String.fromEnvironment('REVENUECAT_IOS_KEY');
  static const revenueCatAndroidKey = String.fromEnvironment(
    'REVENUECAT_ANDROID_KEY',
  );
  static const privacyUrl = String.fromEnvironment('PRIVACY_POLICY_URL');
  static const termsUrl = String.fromEnvironment('TERMS_URL');
  // Enable only after the paid features and store/legal configuration ship.
  static const premiumSalesEnabled = bool.fromEnvironment(
    'PREMIUM_SALES_ENABLED',
  );
  static bool get hasLegalUrls => [privacyUrl, termsUrl].every((value) {
    final uri = Uri.tryParse(value);
    return uri != null && uri.scheme == 'https' && uri.host.isNotEmpty;
  });
  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabasePublishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
  );

  /// Sign in with Apple: turn on once the Apple provider is enabled in
  /// Supabase (Auth → Providers) with the app's bundle id.
  static const appleSignIn = bool.fromEnvironment('APPLE_SIGN_IN');

  /// Email link sign-in: turn on once Supabase sends mail through a custom
  /// SMTP server (the built-in sender only reaches the project team).
  static const emailSignIn = bool.fromEnvironment('EMAIL_SIGN_IN');

  /// Google sign-in: the iOS and Web OAuth client ids from Google Cloud
  /// (the Web one is also set in Supabase → Auth → Providers → Google).
  static const googleIosClientId = String.fromEnvironment(
    'GOOGLE_IOS_CLIENT_ID',
  );
  static const googleWebClientId = String.fromEnvironment(
    'GOOGLE_WEB_CLIENT_ID',
  );
  static bool get hasGoogle => googleWebClientId.isNotEmpty;

  /// False in tests and in builds made without the env file: the app then
  /// runs fully offline, as before.
  static bool get hasSupabase =>
      supabaseUrl.isNotEmpty && supabasePublishableKey.isNotEmpty;
}
