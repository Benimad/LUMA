import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Bookmarked article ids, kept on this phone only (shared_preferences).
/// "Delete everything" in Settings clears them with the rest of the data.
class SavedArticles extends ChangeNotifier {
  SavedArticles();

  /// The app-wide store used by the Advice tab.
  static final SavedArticles shared = SavedArticles();

  static const prefsKey = 'advice_saved_articles';

  final List<String> _ids = [];
  Future<void>? _loading;

  /// Saved ids, newest first.
  List<String> get ids => List.unmodifiable(_ids);

  bool isSaved(String id) => _ids.contains(id);

  /// Reads the saved ids once. Safe to call many times.
  Future<void> load() => _loading ??= _read();

  Future<void> _read() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final stored = prefs.getStringList(prefsKey) ?? const [];
      _ids
        ..clear()
        ..addAll(stored);
      notifyListeners();
    } catch (_) {
      // Storage unavailable: the list simply starts empty.
    }
  }

  Future<void> toggle(String id) async {
    if (!_ids.remove(id)) _ids.insert(0, id);
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(prefsKey, _ids);
    } catch (_) {
      // Kept in memory for this session if storage fails.
    }
  }
}
