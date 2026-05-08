class StoryModel {
  final String videoId;
  final String title;
  final String? originalTitle;
  final String thumbnail;
  final String channel;
  final DateTime? addedAt;
  final DateTime? publishedAt;

  const StoryModel({
    required this.videoId,
    required this.title,
    required this.thumbnail,
    required this.channel,
    this.originalTitle,
    this.addedAt,
    this.publishedAt,
  });

  factory StoryModel.fromJson(Map<String, dynamic> json) {
    return StoryModel(
      videoId: (json['videoId'] as String?) ?? '',
      title: (json['title'] as String?) ?? '',
      originalTitle: json['originalTitle'] as String?,
      thumbnail: (json['thumbnail'] as String?) ?? '',
      channel: (json['channel'] as String?) ?? '',
      addedAt: _parseDate(json['addedAt']),
      publishedAt: _parseDate(json['publishedAt']),
    );
  }

  static DateTime? _parseDate(dynamic raw) {
    if (raw is String && raw.isNotEmpty) {
      return DateTime.tryParse(raw);
    }
    return null;
  }
}
