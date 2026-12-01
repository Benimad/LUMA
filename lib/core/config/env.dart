/// Build-time settings, passed with
/// `flutter run --dart-define-from-file=env/dev.json` (see env/example.json).
///
/// Only public values belong here. The Supabase publishable key is safe in
/// the app because every private table is protected by RLS. Secret keys,
/// the service_role key and AI provider keys stay in Edge Functions.
abstract final class Env {
  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabasePublishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
  );

  /// False in tests and in builds made without the env file: the app then
  /// runs fully offline, as before.
  static bool get hasSupabase =>
      supabaseUrl.isNotEmpty && supabasePublishableKey.isNotEmpty;
}
