import '../constants/app_strings.dart';
import '../../models/news_article_model.dart';

class ArticleShare {
  ArticleShare._();

  static String buildText(NewsArticleModel article) {
    final buffer = StringBuffer()
      ..writeln(article.headline)
      ..writeln();
    if (article.summary.trim().isNotEmpty) {
      buffer
        ..writeln(article.summary)
        ..writeln();
    }
    buffer
      ..writeln('${AppStrings.shareReadMore}: ${AppStrings.shareSiteUrl}')
      ..writeln()
      ..write(AppStrings.shareHashtags);
    return buffer.toString();
  }
}
