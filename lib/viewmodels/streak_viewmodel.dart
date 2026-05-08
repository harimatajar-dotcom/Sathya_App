import 'package:flutter/foundation.dart';

import '../models/streak_model.dart';

class StreakViewModel extends ChangeNotifier {
  StreakModel _streak;
  bool _shownThisSession = false;

  StreakViewModel({StreakModel? initial})
      : _streak = initial ??
            const StreakModel(currentDay: 2, bonusDay: 7, todayClaimed: false);

  StreakModel get streak => _streak;
  bool get shouldShowOnLaunch => !_shownThisSession;

  void markShown() {
    if (_shownThisSession) return;
    _shownThisSession = true;
    notifyListeners();
  }

  void claimToday() {
    if (_streak.todayClaimed) return;
    _streak = _streak.copyWith(
      currentDay: (_streak.currentDay + 1).clamp(0, _streak.bonusDay),
      todayClaimed: true,
    );
    notifyListeners();
  }
}
