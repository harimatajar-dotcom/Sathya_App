import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/share/article_share.dart';
import '../../core/theme/app_palette.dart';
import '../../models/news_article_model.dart';
import '../../viewmodels/dashboard_viewmodel.dart';
import '../../viewmodels/streak_viewmodel.dart';
import '../../viewmodels/theme_viewmodel.dart';
import '../../widgets/bottom_combined_card.dart';
import '../story_player/story_player_view.dart';
import '../../widgets/news_card.dart';
import '../../widgets/sathyam_app_bar.dart';
import '../../widgets/scratch_nudge_banner.dart';
import '../../widgets/status_row.dart';
import '../../widgets/stories_strip.dart';
import '../../widgets/streak_modal.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<DashboardViewModel>().loadInitial();
      _maybeShowStreak();
    });
  }

  Future<void> _maybeShowStreak() async {
    final streakVm = context.read<StreakViewModel>();
    if (!streakVm.shouldShowOnLaunch) return;
    streakVm.markShown();
    await Future<void>.delayed(const Duration(milliseconds: 350));
    if (!mounted) return;
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.7),
      barrierDismissible: true,
      builder: (dialogCtx) => StreakModal(
        streak: streakVm.streak,
        onContinue: () => Navigator.of(dialogCtx).pop(),
      ),
    );
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final pos = _scrollController.position;
    if (pos.pixels >= pos.maxScrollExtent - 600) {
      context.read<DashboardViewModel>().loadMore();
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Scaffold(
      backgroundColor: palette.scaffoldBg,
      extendBody: true,
      appBar: _buildAppBar(context),
      body: _DashboardBody(scrollController: _scrollController),
      bottomNavigationBar: const _StickyBottomBar(),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(AppDimensions.appBarHeight),
      child: Selector<DashboardViewModel,
          ({bool isLive, int streak, bool hasUnread})>(
        selector: (_, vm) => (
          isLive: vm.isLive,
          streak: vm.streak,
          hasUnread: vm.hasUnreadNotifications,
        ),
        builder: (_, dashState, __) {
          return Selector<ThemeViewModel, bool>(
            selector: (_, t) => t.isDark,
            builder: (innerCtx, isDark, ___) => SathyamAppBar(
              isLive: dashState.isLive,
              streak: dashState.streak,
              hasUnreadNotifications: dashState.hasUnread,
              isDarkMode: isDark,
              onBellTap:
                  innerCtx.read<DashboardViewModel>().markNotificationsRead,
              onThemeToggle: innerCtx.read<ThemeViewModel>().toggle,
              onEarnTap: () => ScaffoldMessenger.of(innerCtx).showSnackBar(
                const SnackBar(content: Text('Earn screen pending')),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _DashboardBody extends StatelessWidget {
  final ScrollController scrollController;

  const _DashboardBody({required this.scrollController});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.accent,
      onRefresh: () => context.read<DashboardViewModel>().refresh(),
      child: CustomScrollView(
        controller: scrollController,
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverToBoxAdapter(
            child: Selector<DashboardViewModel,
                ({int count, bool loading})>(
              selector: (_, vm) =>
                  (count: vm.stories.length, loading: vm.isLoadingStories),
              builder: (_, state, __) {
                final vm = context.read<DashboardViewModel>();
                return StoriesStrip(
                  stories: vm.stories,
                  isLoading: state.loading,
                  onStoryTap: (story) {
                    final stories = vm.stories;
                    final index = stories.indexWhere(
                      (s) => s.videoId == story.videoId,
                    );
                    Navigator.of(context).push(
                      StoryPlayerView.route(
                        stories: stories,
                        initialIndex: index < 0 ? 0 : index,
                      ),
                    );
                  },
                );
              },
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppDimensions.paddingDefault,
              AppDimensions.paddingSmall,
              AppDimensions.paddingDefault,
              AppDimensions.paddingMedium,
            ),
            sliver: SliverToBoxAdapter(
              child: Selector<DashboardViewModel, int>(
                selector: (_, vm) => vm.pendingScratchCards,
                builder: (_, count, __) => count > 0
                    ? ScratchNudgeBanner(
                        pendingCards: count,
                        onScratchTap: context
                            .read<DashboardViewModel>()
                            .clearScratchNudge,
                      )
                    : const SizedBox.shrink(),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingDefault,
            ),
            sliver: SliverToBoxAdapter(
              child: StatusRow(
                onRefresh: () =>
                    context.read<DashboardViewModel>().refresh(),
              ),
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(height: AppDimensions.paddingDefault),
          ),
          const _ArticlesSliver(),
          const _LoadingMoreSliver(),
          const SliverToBoxAdapter(
            child: SizedBox(height: AppDimensions.paddingXLarge),
          ),
        ],
      ),
    );
  }
}

class _ArticlesSliver extends StatelessWidget {
  const _ArticlesSliver();

  @override
  Widget build(BuildContext context) {
    return Selector<DashboardViewModel,
        ({bool initial, String? error, int count})>(
      selector: (_, vm) => (
        initial: vm.isLoadingInitial,
        error: vm.errorMessage,
        count: vm.articles.length,
      ),
      builder: (_, state, __) {
        if (state.initial && state.count == 0) {
          return const SliverFillRemaining(
            hasScrollBody: false,
            child: _LoadingState(),
          );
        }
        if (state.error != null && state.count == 0) {
          return SliverFillRemaining(
            hasScrollBody: false,
            child: _ErrorState(message: state.error!),
          );
        }
        if (state.count == 0) {
          return const SliverFillRemaining(
            hasScrollBody: false,
            child: _EmptyState(),
          );
        }

        return SliverList.separated(
          itemCount: state.count,
          separatorBuilder: (_, __) =>
              const SizedBox(height: AppDimensions.paddingMedium),
          itemBuilder: (_, i) => _ArticleSlot(index: i),
        );
      },
    );
  }
}

class _ArticleSlot extends StatelessWidget {
  final int index;
  const _ArticleSlot({required this.index});

  Future<void> _shareArticle(NewsArticleModel article) {
    return Share.share(
      ArticleShare.buildText(article),
      subject: article.headline,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Selector<DashboardViewModel,
        ({NewsArticleModel article, bool expanded})>(
      selector: (_, vm) {
        final article = vm.articles[index];
        return (article: article, expanded: vm.isExpanded(article.id));
      },
      builder: (_, state, __) => Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingDefault,
        ),
        child: NewsCard(
          article: state.article,
          isExpanded: state.expanded,
          onToggleExpand: () =>
              context.read<DashboardViewModel>().toggleExpanded(state.article.id),
          onShare: () => _shareArticle(state.article),
        ),
      ),
    );
  }
}

class _LoadingMoreSliver extends StatelessWidget {
  const _LoadingMoreSliver();

  @override
  Widget build(BuildContext context) {
    return Selector<DashboardViewModel, bool>(
      selector: (_, vm) => vm.isLoadingMore,
      builder: (_, loading, __) {
        if (!loading) {
          return const SliverToBoxAdapter(child: SizedBox.shrink());
        }
        return const SliverPadding(
          padding: EdgeInsets.symmetric(vertical: AppDimensions.paddingDefault),
          sliver: SliverToBoxAdapter(
            child: Center(
              child: SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.4,
                  color: AppColors.accent,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(AppDimensions.paddingXLarge),
      child: Center(
        child: SizedBox(
          width: 28,
          height: 28,
          child: CircularProgressIndicator(
            strokeWidth: 2.6,
            color: AppColors.accent,
          ),
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  const _ErrorState({required this.message});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.paddingXLarge),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.cloud_off_outlined, size: 36, color: palette.textMuted),
          const SizedBox(height: AppDimensions.paddingMedium),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(color: palette.textMuted, fontSize: 14),
          ),
          const SizedBox(height: AppDimensions.paddingDefault),
          OutlinedButton.icon(
            onPressed: () => context.read<DashboardViewModel>().refresh(),
            icon: const Icon(Icons.refresh, size: 16),
            label: const Text('പുതുക്കുക'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.accent,
              side: const BorderSide(color: AppColors.accent),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.paddingXLarge),
      child: Center(
        child: Text(
          'വാർത്തകൾ ഇല്ല',
          style: TextStyle(color: palette.textMuted, fontSize: 14),
        ),
      ),
    );
  }
}

class _StickyBottomBar extends StatelessWidget {
  const _StickyBottomBar();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Selector<DashboardViewModel, bool>(
        selector: (_, vm) => vm.radioLive,
        builder: (_, live, __) => BottomCombinedCard(
          radioLive: live,
          onTuneIn: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Tune in pending')),
          ),
        ),
      ),
    );
  }
}
