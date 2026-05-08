class NewsArticleModel {
  final String id;
  final String headline;
  final String summary;
  final String source;
  final String? sourceUrl;
  final bool isBreaking;
  final DateTime createdAt;
  final String? imageUrl;

  const NewsArticleModel({
    required this.id,
    required this.headline,
    required this.summary,
    required this.source,
    required this.isBreaking,
    required this.createdAt,
    this.sourceUrl,
    this.imageUrl,
  });

  factory NewsArticleModel.fromJson(Map<String, dynamic> json) {
    final created = json['createdAt'];
    final createdIso = json['createdAtIso'] as String?;

    DateTime parsedCreated;
    if (created is int) {
      parsedCreated = DateTime.fromMillisecondsSinceEpoch(created);
    } else if (createdIso != null) {
      parsedCreated = DateTime.parse(createdIso);
    } else {
      parsedCreated = DateTime.now();
    }

    return NewsArticleModel(
      id: json['id'] as String,
      headline: (json['headline'] as String?) ?? '',
      summary: (json['summary'] as String?) ?? '',
      source: (json['source'] as String?) ?? 'Unknown',
      sourceUrl: json['sourceUrl'] as String?,
      isBreaking: (json['isBreaking'] as bool?) ?? false,
      createdAt: parsedCreated,
      imageUrl: json['imageUrl'] as String?,
    );
  }
}
