import 'news_article_model.dart';

class NewsResponse {
  final List<NewsArticleModel> items;
  final int total;
  final String? nextBefore;
  final bool fallback;

  const NewsResponse({
    required this.items,
    required this.total,
    required this.fallback,
    this.nextBefore,
  });

  factory NewsResponse.fromJson(Map<String, dynamic> json) {
    final rawItems = (json['items'] as List<dynamic>?) ?? const [];
    return NewsResponse(
      items: rawItems
          .whereType<Map<String, dynamic>>()
          .map(NewsArticleModel.fromJson)
          .toList(),
      total: (json['total'] as int?) ?? 0,
      nextBefore: json['nextBefore'] as String?,
      fallback: (json['fallback'] as bool?) ?? false,
    );
  }
}
