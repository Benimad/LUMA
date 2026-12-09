import 'dart:math';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Why a question could not be answered (shown in plain words by the UI).
enum AskError { notConfigured, busy, offline, failed }

class AskException implements Exception {
  const AskException(this.error);

  final AskError error;

  @override
  String toString() => 'AskException($error)';
}

/// One message of the conversation (kept in memory only).
class AskMessage {
  const AskMessage({required this.fromUser, required this.text});

  final bool fromUser;
  final String text;

  Map<String, String> toJson() => {
    'role': fromUser ? 'user' : 'assistant',
    'content': text,
  };
}

/// Answers questions through the "ask" Supabase Edge Function. The API key
/// of the AI provider lives only in Supabase secrets (CLAUDE.md).
abstract class AskService {
  Future<String> ask({
    required String question,
    required String language,
    required Map<String, Object> context,
    List<AskMessage> history = const [],
  });

  /// The Premium weekly report from [context] (with a `week` summary).
  Future<String> weeklyReport({
    required String language,
    required Map<String, Object> context,
  });

  /// Set in main once Supabase is ready; unavailable otherwise.
  static AskService instance = const UnavailableAskService();
}

/// No Supabase (tests, offline builds): every question fails politely.
class UnavailableAskService implements AskService {
  const UnavailableAskService();

  @override
  Future<String> ask({
    required String question,
    required String language,
    required Map<String, Object> context,
    List<AskMessage> history = const [],
  }) async => throw const AskException(AskError.notConfigured);

  @override
  Future<String> weeklyReport({
    required String language,
    required Map<String, Object> context,
  }) async => throw const AskException(AskError.notConfigured);
}

class SupabaseAskService implements AskService {
  const SupabaseAskService();

  @override
  Future<String> weeklyReport({
    required String language,
    required Map<String, Object> context,
  }) => _call({'mode': 'weekly', 'language': language, 'context': context});

  @override
  Future<String> ask({
    required String question,
    required String language,
    required Map<String, Object> context,
    List<AskMessage> history = const [],
  }) => _call({
    'question': question,
    'language': language,
    'context': context,
    'history': [
      for (final m in history.reversed.take(6).toList().reversed) m.toJson(),
    ],
  });

  /// A random id for this install, sent so the server can apply its daily
  /// cost limit per device (it stores only a hash). Not tied to the user,
  /// not part of backups or exports.
  static Future<String> _installId() async {
    const key = 'ask_install_id';
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(key);
    if (saved != null && saved.isNotEmpty) return saved;
    final r = Random.secure();
    final id = List.generate(
      16,
      (_) => r.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
    await prefs.setString(key, id);
    return id;
  }

  Future<String> _call(Map<String, Object> body) async {
    try {
      final res = await Supabase.instance.client.functions
          .invoke('ask', body: {...body, 'device': await _installId()})
          // Gemma thinks before it answers (~30 s, longer for the weekly
          // report) and the server retries when Google is busy.
          .timeout(const Duration(seconds: 145));
      final data = res.data;
      final answer = data is Map ? data['answer'] : null;
      if (answer is String && answer.trim().isNotEmpty) return answer.trim();
      throw const AskException(AskError.failed);
    } on FunctionException catch (e) {
      final code = e.details is Map ? (e.details as Map)['error'] : null;
      throw AskException(switch ((e.status, code)) {
        (503, _) || (_, 'not_configured') => AskError.notConfigured,
        (429, _) => AskError.busy,
        (504, _) => AskError.busy,
        _ => AskError.failed,
      });
    } on AskException {
      rethrow;
    } catch (_) {
      throw const AskException(AskError.offline);
    }
  }
}
