import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:cycle_app/core/config/env.dart';

/// Connects the Supabase client when the build has its settings.
///
/// Petaly is local-first: if this fails (no settings, or the stored session
/// can't be read) the app still opens and works on the phone. Returns
/// whether Supabase is ready.
Future<bool> initSupabase() async {
  if (!Env.hasSupabase) return false;
  try {
    await Supabase.initialize(
      url: Env.supabaseUrl,
      publishableKey: Env.supabasePublishableKey,
    );
    return true;
  } catch (e) {
    debugPrint('Supabase is not available: $e');
    return false;
  }
}
