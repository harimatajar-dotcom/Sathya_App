import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_dimensions.dart';
import '../core/constants/app_strings.dart';
import '../core/constants/app_text_styles.dart';
import '../core/theme/app_palette.dart';
import '../models/news_article_model.dart';
import 'whatsapp_share_button.dart';

class NewsCard extends StatelessWidget {
  static const double _heroImageHeight = 176.0;

  final NewsArticleModel article;
  final bool isExpanded;
  final VoidCallback? onToggleExpand;
  final VoidCallback? onShare;

  const NewsCard({
    super.key,
    required this.article,
    required this.isExpanded,
    this.onToggleExpand,
    this.onShare,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      decoration: BoxDecoration(
        color: palette.cardBg,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
        border: Border.all(color: palette.cardBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (article.imageUrl != null) _HeroImage(url: article.imageUrl!),
          Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingDefault),
            child: _Body(
              article: article,
              palette: palette,
              isExpanded: isExpanded,
              onToggleExpand: onToggleExpand,
              onShare: onShare,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroImage extends StatelessWidget {
  final String url;
  const _HeroImage({required this.url});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return SizedBox(
      height: NewsCard._heroImageHeight,
      width: double.infinity,
      child: Image.network(
        url,
        fit: BoxFit.cover,
        loadingBuilder: (_, child, progress) {
          if (progress == null) return child;
          return Container(color: palette.surfacePill);
        },
        errorBuilder: (_, __, ___) => Container(
          color: palette.surfacePill,
          alignment: Alignment.center,
          child: Icon(
            Icons.image_outlined,
            size: 32,
            color: palette.textMuted,
          ),
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  final NewsArticleModel article;
  final AppPalette palette;
  final bool isExpanded;
  final VoidCallback? onToggleExpand;
  final VoidCallback? onShare;

  const _Body({
    required this.article,
    required this.palette,
    required this.isExpanded,
    required this.onToggleExpand,
    required this.onShare,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Flexible(child: _SourcePill(label: article.source, palette: palette)),
            const SizedBox(width: AppDimensions.paddingSmall),
            Text(
              _relativeTime(article.createdAt),
              style: AppTextStyles.timeChip.copyWith(color: palette.textMuted),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.paddingMedium),
        Text(
          article.headline,
          style: AppTextStyles.headline.copyWith(color: palette.textPrimary),
        ),
        const SizedBox(height: AppDimensions.paddingMedium),
        AnimatedSize(
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeInOutCubic,
          alignment: Alignment.topCenter,
          child: Text(
            article.summary,
            maxLines: isExpanded ? null : 3,
            overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
            style: AppTextStyles.body.copyWith(color: palette.textMuted),
          ),
        ),
        const SizedBox(height: AppDimensions.paddingMedium),
        Row(
          children: [
            InkWell(
              onTap: onToggleExpand,
              borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedRotation(
                      duration: const Duration(milliseconds: 240),
                      turns: isExpanded ? 0.5 : 0,
                      child: const Icon(
                        Icons.arrow_downward,
                        size: 14,
                        color: AppColors.accent,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      isExpanded ? 'കുറയ്ക്കുക' : AppStrings.readMore,
                      style: AppTextStyles.readMoreLink,
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            WhatsappShareButton(onPressed: onShare),
          ],
        ),
      ],
    );
  }

  static String _relativeTime(DateTime t) {
    final diff = DateTime.now().difference(t);
    if (diff.inMinutes < 1) return AppStrings.now;
    if (diff.inMinutes < 60) return '${diff.inMinutes} മിനിറ്റ് മുൻപ്';
    if (diff.inHours < 24) return '${diff.inHours} മണിക്കൂർ മുൻപ്';
    return '${diff.inDays} ദിവസം മുൻപ്';
  }
}

class _SourcePill extends StatelessWidget {
  final String label;
  final AppPalette palette;
  const _SourcePill({required this.label, required this.palette});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMedium,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: palette.sourcePillBg,
        borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyles.sourcePill.copyWith(color: palette.sourcePillFg),
      ),
    );
  }
}
