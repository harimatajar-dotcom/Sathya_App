import 'package:flutter/foundation.dart';

import '../models/story_model.dart';

class StoryPlayerViewModel extends ChangeNotifier {
  final List<StoryModel> stories;
  int _currentIndex;

  StoryPlayerViewModel({
    required this.stories,
    int initialIndex = 0,
  }) : _currentIndex = initialIndex.clamp(0, stories.length - 1);

  int get currentIndex => _currentIndex;
  int get total => stories.length;
  StoryModel get current => stories[_currentIndex];
  bool get hasNext => _currentIndex < stories.length - 1;
  bool get hasPrevious => _currentIndex > 0;

  bool next() {
    if (!hasNext) return false;
    _currentIndex++;
    notifyListeners();
    return true;
  }

  bool previous() {
    if (!hasPrevious) return false;
    _currentIndex--;
    notifyListeners();
    return true;
  }
}
