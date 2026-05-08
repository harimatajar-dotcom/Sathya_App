import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/story_model.dart';
import '../../viewmodels/story_player_viewmodel.dart';
import '../../widgets/story_progress_bars.dart';

class StoryPlayerView extends StatefulWidget {
  const StoryPlayerView({super.key});

  static Route<void> route({
    required List<StoryModel> stories,
    int initialIndex = 0,
  }) {
    return MaterialPageRoute(
      fullscreenDialog: true,
      builder: (_) => ChangeNotifierProvider(
        create: (_) => StoryPlayerViewModel(
          stories: stories,
          initialIndex: initialIndex,
        ),
        child: const StoryPlayerView(),
      ),
    );
  }

  @override
  State<StoryPlayerView> createState() => _StoryPlayerViewState();
}

class _StoryPlayerViewState extends State<StoryPlayerView>
    with SingleTickerProviderStateMixin {
  static const _storyDuration = Duration(seconds: 6);

  late final AnimationController _progress;

  @override
  void initState() {
    super.initState();
    _progress = AnimationController(vsync: this, duration: _storyDuration)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) _advance();
      })
      ..forward();
  }

  void _advance() {
    final vm = context.read<StoryPlayerViewModel>();
    if (!vm.next()) {
      Navigator.of(context).maybePop();
      return;
    }
    _progress
      ..reset()
      ..forward();
  }

  void _retreat() {
    final vm = context.read<StoryPlayerViewModel>();
    vm.previous();
    _progress
      ..reset()
      ..forward();
  }

  void _handleTapUp(TapUpDetails details) {
    final width = MediaQuery.of(context).size.width;
    if (details.globalPosition.dx < width / 2) {
      _retreat();
    } else {
      _advance();
    }
  }

  void _holdStart() => _progress.stop();
  void _holdEnd() => _progress.forward();

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  String _hqThumbnail(StoryModel s) {
    if (s.videoId.isNotEmpty) {
      return 'https://i.ytimg.com/vi/${s.videoId}/hqdefault.jpg';
    }
    return s.thumbnail;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTapUp: _handleTapUp,
        onLongPressStart: (_) => _holdStart(),
        onLongPressEnd: (_) => _holdEnd(),
        onVerticalDragEnd: (details) {
          final v = details.primaryVelocity ?? 0;
          if (v > 250) Navigator.of(context).maybePop();
        },
        behavior: HitTestBehavior.opaque,
        child: Stack(
          children: [
            Positioned.fill(
              child: Selector<StoryPlayerViewModel, StoryModel>(
                selector: (_, vm) => vm.current,
                builder: (_, story, __) {
                  final url = _hqThumbnail(story);
                  if (url.isEmpty) {
                    return const ColoredBox(color: Colors.black);
                  }
                  return AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: Image.network(
                      url,
                      key: ValueKey(story.videoId),
                      fit: BoxFit.cover,
                      loadingBuilder: (_, child, progress) {
                        if (progress == null) return child;
                        return const ColoredBox(color: Colors.black);
                      },
                      errorBuilder: (_, __, ___) =>
                          const _ThumbnailFallback(),
                    ),
                  );
                },
              ),
            ),
            const _TopGradient(),
            const _BottomGradient(),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Selector<StoryPlayerViewModel,
                      ({int idx, int total, StoryModel current})>(
                    selector: (_, vm) => (
                      idx: vm.currentIndex,
                      total: vm.total,
                      current: vm.current,
                    ),
                    builder: (_, state, __) => Column(
                      children: [
                        AnimatedBuilder(
                          animation: _progress,
                          builder: (_, __) => StoryProgressBars(
                            total: state.total,
                            currentIndex: state.idx,
                            currentProgress: _progress.value,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _StoryHeader(
                          channel: state.current.channel,
                          title: state.current.title,
                          onClose: () => Navigator.of(context).maybePop(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  child: Selector<StoryPlayerViewModel, StoryModel>(
                    selector: (_, vm) => vm.current,
                    builder: (_, story, __) =>
                        story.originalTitle == null ||
                                story.originalTitle!.trim().isEmpty
                            ? const SizedBox.shrink()
                            : Text(
                                story.originalTitle!,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  height: 1.4,
                                ),
                              ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ThumbnailFallback extends StatelessWidget {
  const _ThumbnailFallback();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF111111),
      alignment: Alignment.center,
      child: const Icon(Icons.play_circle_outline,
          color: Colors.white24, size: 64),
    );
  }
}

class _TopGradient extends StatelessWidget {
  const _TopGradient();

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      height: 160,
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withValues(alpha: 0.7),
                Colors.transparent,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BottomGradient extends StatelessWidget {
  const _BottomGradient();

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      height: 140,
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [
                Colors.black.withValues(alpha: 0.6),
                Colors.transparent,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StoryHeader extends StatelessWidget {
  final String channel;
  final String title;
  final VoidCallback onClose;

  const _StoryHeader({
    required this.channel,
    required this.title,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                channel,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Material(
          color: Colors.white.withValues(alpha: 0.15),
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onClose,
            child: const SizedBox(
              width: 36,
              height: 36,
              child: Icon(Icons.close, color: Colors.white, size: 20),
            ),
          ),
        ),
      ],
    );
  }
}
