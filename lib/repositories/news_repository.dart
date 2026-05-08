import 'package:dio/dio.dart';

import '../core/api/api_client.dart';
import '../core/api/api_exception.dart';
import '../core/api/endpoints.dart';
import '../models/news_response.dart';

class NewsRepository {
  final ApiClient _client;

  NewsRepository({ApiClient? client}) : _client = client ?? ApiClient();

  Future<NewsResponse> fetchNews({int limit = 50, String? before}) async {
    try {
      final response = await _client.dio.get<Map<String, dynamic>>(
        Endpoints.news,
        queryParameters: {
          'limit': limit,
          if (before != null) 'before': before,
        },
      );
      final data = response.data;
      if (data == null) {
        throw const ApiException('Empty response');
      }
      return NewsResponse.fromJson(data);
    } on DioException catch (e) {
      throw ApiException(
        e.message ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    }
  }
}
