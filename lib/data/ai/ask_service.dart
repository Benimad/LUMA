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
}

class SupabaseAskService implements AskService {
  const SupabaseAskService();

  @override
  Future<String> ask({
    required String question,
    required String language,
    required Map<String, Object> context,
    List<AskMessage> history = const [],
  }) async {
    try {
      final res = await Supabase.instance.client.functions
          .invoke(
            'ask',
            body: {
              'question': question,
              'language': language,
              'context': context,
              'history': [
                for (final m in history.reversed.take(6).toList().reversed)
                  m.toJson(),
              ],
            },
          )
          .timeout(const Duration(seconds: 35));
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
