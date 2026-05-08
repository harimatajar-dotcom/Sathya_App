import 'package:flutter/foundation.dart';

import '../models/news_article_model.dart';
import '../models/story_model.dart';
import '../repositories/news_repository.dart';
import '../repositories/stories_repository.dart';

class DashboardViewModel extends ChangeNotifier {
  final NewsRepository _newsRepo;
  final StoriesRepository _storiesRepo;

  DashboardViewModel({
    NewsRepository? newsRepository,
    StoriesRepository? storiesRepository,
  })  : _newsRepo = newsRepository ?? NewsRepository(),
        _storiesRepo = storiesRepository ?? StoriesRepository();

  bool _isLive = true;
  int _streak = 1;
  int _pendingScratchCards = 1;
  bool _hasUnreadNotifications = true;
  bool _radioLive = true;

  final List<StoryModel> _stories = [];
  final List<NewsArticleModel> _articles = [];
  final Set<String> _expandedIds = <String>{};

  bool _isLoadingInitial = false;
  bool _isLoadingMore = false;
  bool _isLoadingStories = false;
  String? _errorMessage;
  String? _nextBefore;
  bool _hasMore = true;

  bool get isLive => _isLive;
  int get streak => _streak;
  int get pendingScratchCards => _pendingScratchCards;
  bool get hasUnreadNotifications => _hasUnreadNotifications;
  bool get radioLive => _radioLive;
  List<StoryModel> get stories => List.unmodifiable(_stories);
  List<NewsArticleModel> get articles => List.unmodifiable(_articles);

  bool get isLoadingInitial => _isLoadingInitial;
  bool get isLoadingMore => _isLoadingMore;
  bool get isLoadingStories => _isLoadingStories;
  String? get errorMessage => _errorMessage;
  bool get hasMore => _hasMore;

  bool isExpanded(String id) => _expandedIds.contains(id);

  void toggleExpanded(String id) {
    if (_expandedIds.contains(id)) {
      _expandedIds.remove(id);
    } else {
      _expandedIds.add(id);
    }
    notifyListeners();
  }

  void markNotificationsRead() {
    if (!_hasUnreadNotifications) return;
    _hasUnreadNotifications = false;
    notifyListeners();
  }

  void clearScratchNudge() {
    if (_pendingScratchCards == 0) return;
    _pendingScratchCards = 0;
    notifyListeners();
  }

  Future<void> loadInitial() async {
    if (_isLoadingInitial) return;
    _isLoadingInitial = true;
    _isLoadingStories = true;
    _errorMessage = null;
    notifyListeners();

    final results = await Future.wait([
      _fetchNewsSafely(),
      _fetchStoriesSafely(),
    ]);

    final newsResult = results[0];
    if (newsResult != null) {
      _errorMessage = newsResult;
    }

    _isLoadingInitial = false;
    _isLoadingStories = false;
    notifyListeners();
  }

  Future<String?> _fetchNewsSafely() async {
    try {
      final response = await _newsRepo.fetchNews(limit: 50);
      _articles
        ..clear()
        ..addAll(response.items);
      _nextBefore = response.nextBefore;
      _hasMore = response.nextBefore != null;
      return null;
    } catch (_) {
      return 'വാർത്ത ലോഡുചെയ്യാൻ കഴിഞ്ഞില്ല';
    }
  }

  Future<String?> _fetchStoriesSafely() async {
    try {
      final list = await _storiesRepo.fetchStories();
      _stories
        ..clear()
        ..addAll(list);
      return null;
    } catch (_) {
      return 'stories failed';
    }
  }

  Future<void> refresh() async {
    _expandedIds.clear();
    await loadInitial();
  }

  Future<void> loadMore() async {
    if (_isLoadingMore || !_hasMore || _nextBefore == null) return;
    _isLoadingMore = true;
    notifyListeners();

    try {
      final response =
          await _newsRepo.fetchNews(limit: 50, before: _nextBefore);
      _articles.addAll(response.items);
      _nextBefore = response.nextBefore;
      _hasMore = response.nextBefore != null;
    } catch (_) {
      // soft fail — keep existing items, allow retry on next scroll
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }
}
