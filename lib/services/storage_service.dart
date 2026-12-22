import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/bookmark.dart';
import '../models/knowledge_content.dart';
import '../models/quiz_attempt.dart';
import '../models/user_history.dart';

class StorageService {
  static const contentsKey = 'contents';
  static const userHistoryKey = 'user_history';
  static const quizAttemptsKey = 'quiz_attempts';
  static const bookmarksKey = 'bookmarks';
  static const dailyContentKey = 'daily_content';
  static const _readHistoryMigrationKey = 'read_history_migration_version';
  static const _readHistoryMigrationVersion = 1;

  Future<bool> containsKey(String key) async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.containsKey(key);
  }

  Future<List<KnowledgeContent>> loadContents({
    List<KnowledgeContent> fallback = const [],
  }) => _readList(contentsKey, fallback, KnowledgeContent.fromJson);

  Future<void> saveContents(List<KnowledgeContent> contents) =>
      _writeList(contentsKey, contents, (item) => item.toJson());

  Future<List<UserHistory>> loadHistory({
    List<UserHistory> fallback = const [],
  }) => _readList(userHistoryKey, fallback, UserHistory.fromJson);

  Future<void> saveHistory(List<UserHistory> history) =>
      _writeList(userHistoryKey, history, (item) => item.toJson());

  Future<bool> isReadHistoryMigrationComplete() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.getInt(_readHistoryMigrationKey) ==
        _readHistoryMigrationVersion;
  }

  Future<void> completeReadHistoryMigration() async {
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setInt(
      _readHistoryMigrationKey,
      _readHistoryMigrationVersion,
    );
    if (!saved) {
      throw StateError('Could not persist read history migration version.');
    }
  }

  Future<List<QuizAttempt>> loadQuizAttempts({
    List<QuizAttempt> fallback = const [],
  }) => _readList(quizAttemptsKey, fallback, QuizAttempt.fromJson);

  Future<void> saveQuizAttempts(List<QuizAttempt> attempts) =>
      _writeList(quizAttemptsKey, attempts, (item) => item.toJson());

  Future<List<Bookmark>> loadBookmarks({List<Bookmark> fallback = const []}) =>
      _readList(bookmarksKey, fallback, Bookmark.fromJson);

  Future<void> saveBookmarks(List<Bookmark> bookmarks) =>
      _writeList(bookmarksKey, bookmarks, (item) => item.toJson());

  Future<Map<String, String>?> loadDailyContent() async {
    final preferences = await SharedPreferences.getInstance();
    final raw = preferences.get(dailyContentKey);
    if (raw is! String) {
      return null;
    }

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic> ||
          decoded['date'] is! String ||
          decoded['contentId'] is! String) {
        return null;
      }
      return {
        'date': decoded['date'] as String,
        'contentId': decoded['contentId'] as String,
      };
    } on FormatException {
      return null;
    } on TypeError {
      return null;
    }
  }

  Future<void> saveDailyContent({
    required String date,
    required String contentId,
  }) => _writeJson(dailyContentKey, {'date': date, 'contentId': contentId});

  Future<void> clearDailyContent() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(dailyContentKey);
  }

  Future<List<T>> _readList<T>(
    String key,
    List<T> fallback,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    final preferences = await SharedPreferences.getInstance();
    final raw = preferences.get(key);
    if (raw is! String) {
      return fallback;
    }

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) {
        return fallback;
      }
      return decoded
          .map((item) {
            if (item is! Map<String, dynamic>) {
              throw const FormatException('Stored item is not a JSON object.');
            }
            return fromJson(item);
          })
          .toList(growable: false);
    } on FormatException {
      return fallback;
    } on TypeError {
      return fallback;
    }
  }

  Future<void> _writeList<T>(
    String key,
    List<T> values,
    Map<String, dynamic> Function(T) toJson,
  ) => _writeJson(key, values.map(toJson).toList());

  Future<void> _writeJson(String key, Object value) async {
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setString(key, jsonEncode(value));
    if (!saved) {
      throw StateError('Could not persist "$key" in shared_preferences.');
    }
  }
}
