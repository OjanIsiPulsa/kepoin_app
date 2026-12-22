import 'package:flutter/foundation.dart';

import '../models/bookmark.dart';
import '../models/knowledge_content.dart';
import '../models/quiz_attempt.dart';
import '../models/user_history.dart';
import 'content_repository.dart';
import 'randomization_service.dart';
import 'storage_service.dart';

class AppState extends ChangeNotifier {
  AppState({
    required StorageService storage,
    required this.randomizationService,
    ContentRepository? contentRepository,
    DateTime Function()? clock,
  }) : _storage = storage,
       _contentRepository =
           contentRepository ?? ContentRepository(storage: storage),
       _clock = clock ?? DateTime.now;

  final StorageService _storage;
  final RandomizationService randomizationService;
  final ContentRepository _contentRepository;
  final DateTime Function() _clock;

  final List<KnowledgeContent> _contents = [];
  final List<UserHistory> _history = [];
  final List<QuizAttempt> _quizAttempts = [];
  final List<Bookmark> _bookmarks = [];
  KnowledgeContent? _dailyContent;
  Future<void>? _initialization;
  bool _isInitialized = false;
  int _entryIdCounter = 0;

  List<KnowledgeContent> get contents => List.unmodifiable(_contents);
  List<UserHistory> get history => List.unmodifiable(_history);
  List<QuizAttempt> get quizAttempts => List.unmodifiable(_quizAttempts);
  List<Bookmark> get bookmarks => List.unmodifiable(_bookmarks);
  KnowledgeContent? get dailyContent => _dailyContent;
  bool get isInitialized => _isInitialized;

  Future<void> initialize() => _initialization ??= _initialize();

  Future<void> _initialize() async {
    _contents
      ..clear()
      ..addAll(await _contentRepository.loadContents());
    final contentIds = _contents.map((content) => content.id).toSet();

    _history
      ..clear()
      ..addAll(
        (await _storage.loadHistory()).where(
          (entry) => contentIds.contains(entry.knowledgeId),
        ),
      );
    _quizAttempts
      ..clear()
      ..addAll(await _storage.loadQuizAttempts());
    _bookmarks
      ..clear()
      ..addAll(
        (await _storage.loadBookmarks()).where(
          (bookmark) => contentIds.contains(bookmark.knowledgeId),
        ),
      );

    final savedDailyContent = await _storage.loadDailyContent();
    final today = _dateKey(_clock());
    final savedContent =
        savedDailyContent == null || savedDailyContent['date'] != today
        ? null
        : _findContent(savedDailyContent['contentId']!);
    if (savedContent != null && savedContent.status == 'verified') {
      _dailyContent = savedContent;
      if (!_history.any((entry) => entry.knowledgeId == savedContent.id)) {
        await _recordViewedContent(savedContent);
      }
    } else {
      await _chooseDailyContent(notify: false);
    }

    _isInitialized = true;
    notifyListeners();
  }

  Future<KnowledgeContent?> refreshDailyContent() async {
    _ensureInitialized();
    return _chooseDailyContent(excludeId: _dailyContent?.id);
  }

  Future<KnowledgeContent?> pickRandomContent({
    String? categoryId,
    String? excludeId,
  }) async {
    _ensureInitialized();
    final content = randomizationService.pick(
      contents: _contents,
      history: _history,
      categoryId: categoryId,
      excludeId: excludeId,
    );
    if (content != null) {
      await _recordViewedContent(content);
      notifyListeners();
    }
    return content;
  }

  Future<void> markViewed(String contentId) async {
    _ensureInitialized();
    final content = _findContent(contentId);
    if (content == null) {
      throw ArgumentError.value(contentId, 'contentId', 'Unknown content ID.');
    }
    await _recordViewedContent(content);
    notifyListeners();
  }

  Future<bool> toggleBookmark(String contentId) async {
    _ensureInitialized();
    if (_findContent(contentId) == null) {
      throw ArgumentError.value(contentId, 'contentId', 'Unknown content ID.');
    }

    final index = _bookmarks.indexWhere(
      (bookmark) => bookmark.knowledgeId == contentId,
    );
    final added = index == -1;
    if (added) {
      _bookmarks.add(
        Bookmark(id: 'bookmark_$contentId', knowledgeId: contentId),
      );
    } else {
      _bookmarks.removeAt(index);
    }
    await _storage.saveBookmarks(_bookmarks);
    notifyListeners();
    return added;
  }

  Future<void> recordQuizAttempt({
    required String quizId,
    required int score,
  }) async {
    _ensureInitialized();
    if (score != 0 && score != 100) {
      throw ArgumentError.value(score, 'score', 'Score must be 0 or 100.');
    }

    final answeredAt = _clock();
    _quizAttempts.add(
      QuizAttempt(
        id: 'attempt_${answeredAt.microsecondsSinceEpoch}_${_entryIdCounter++}',
        quizId: quizId,
        score: score,
        answeredAt: answeredAt,
      ),
    );
    await _storage.saveQuizAttempts(_quizAttempts);
    notifyListeners();
  }

  Future<void> saveContent(KnowledgeContent content) async {
    _ensureInitialized();
    final index = _contents.indexWhere((item) => item.id == content.id);
    if (index == -1) {
      _contents.add(content);
    } else {
      _contents[index] = content;
    }
    await _contentRepository.saveContents(_contents);
    notifyListeners();
  }

  Future<void> deleteContent(String contentId) async {
    _ensureInitialized();
    if (!_contents.any((content) => content.id == contentId)) {
      return;
    }
    _contents.removeWhere((content) => content.id == contentId);
    _history.removeWhere((entry) => entry.knowledgeId == contentId);
    _bookmarks.removeWhere((bookmark) => bookmark.knowledgeId == contentId);
    if (_dailyContent?.id == contentId) {
      _dailyContent = null;
      await _storage.clearDailyContent();
    }
    await _contentRepository.saveContents(_contents);
    await _storage.saveHistory(_history);
    await _storage.saveBookmarks(_bookmarks);
    notifyListeners();
  }

  Future<KnowledgeContent?> _chooseDailyContent({
    String? excludeId,
    bool notify = true,
  }) async {
    final content = randomizationService.pick(
      contents: _contents,
      history: _history,
      excludeId: excludeId,
    );
    _dailyContent = content;
    if (content != null) {
      await _recordViewedContent(content);
      await _storage.saveDailyContent(
        date: _dateKey(_clock()),
        contentId: content.id,
      );
    } else {
      await _storage.clearDailyContent();
    }
    if (notify) {
      notifyListeners();
    }
    return content;
  }

  Future<void> _recordViewedContent(KnowledgeContent content) async {
    final viewedAt = _clock();
    _history.add(
      UserHistory(
        id: 'history_${viewedAt.microsecondsSinceEpoch}_${_entryIdCounter++}',
        knowledgeId: content.id,
        viewedAt: viewedAt,
      ),
    );
    await _storage.saveHistory(_history);
  }

  KnowledgeContent? _findContent(String contentId) {
    for (final content in _contents) {
      if (content.id == contentId) {
        return content;
      }
    }
    return null;
  }

  String _dateKey(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  void _ensureInitialized() {
    if (!_isInitialized) {
      throw StateError('AppState.initialize() must complete before use.');
    }
  }
}
