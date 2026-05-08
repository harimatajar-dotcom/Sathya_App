import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:sathya_app/app.dart';
import 'package:sathya_app/core/constants/app_strings.dart';
import 'package:sathya_app/models/news_response.dart';
import 'package:sathya_app/models/story_model.dart';
import 'package:sathya_app/repositories/news_repository.dart';
import 'package:sathya_app/repositories/stories_repository.dart';
import 'package:sathya_app/viewmodels/dashboard_viewmodel.dart';
import 'package:sathya_app/viewmodels/streak_viewmodel.dart';
import 'package:sathya_app/viewmodels/theme_viewmodel.dart';

class _FakeNewsRepository implements NewsRepository {
  @override
  Future<NewsResponse> fetchNews({int limit = 50, String? before}) async {
    return const NewsResponse(items: [], total: 0, fallback: false);
  }
}

class _FakeStoriesRepository implements StoriesRepository {
  @override
  Future<List<StoryModel>> fetchStories() async => const [];
}

Widget _wrap() => MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeViewModel()),
        ChangeNotifierProvider(
          create: (_) => StreakViewModel()..markShown(),
        ),
        ChangeNotifierProvider(
          create: (_) => DashboardViewModel(
            newsRepository: _FakeNewsRepository(),
            storiesRepository: _FakeStoriesRepository(),
          ),
        ),
      ],
      child: const SathyaApp(),
    );

void main() {
  testWidgets('Dashboard renders brand and key sections', (tester) async {
    await tester.pumpWidget(_wrap());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(find.text(AppStrings.brand), findsOneWidget);
    expect(find.text(AppStrings.brandSubtitle), findsOneWidget);
    expect(find.text(AppStrings.live), findsOneWidget);
    expect(find.text(AppStrings.earn), findsOneWidget);
    expect(find.text(AppStrings.tuneIn), findsOneWidget);
    expect(find.text(AppStrings.todayLabel), findsOneWidget);
  });

  testWidgets('Theme toggle flips between dark and light', (tester) async {
    final themeVm = ThemeViewModel();
    expect(themeVm.isDark, isTrue);
    themeVm.toggle();
    expect(themeVm.isDark, isFalse);
  });
}
