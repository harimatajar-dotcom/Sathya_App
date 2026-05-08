import 'package:dio/dio.dart';

import '../core/api/api_client.dart';
import '../core/api/api_exception.dart';
import '../core/api/endpoints.dart';
import '../models/story_model.dart';

class StoriesRepository {
  final ApiClient _client;

  StoriesRepository({ApiClient? client}) : _client = client ?? ApiClient();

  Future<List<StoryModel>> fetchStories() async {
    try {
      final response = await _client.dio.get<List<dynamic>>(Endpoints.stories);
      final data = response.data;
      if (data == null) {
        throw const ApiException('Empty response');
      }
      return data
          .whereType<Map<String, dynamic>>()
          .map(StoryModel.fromJson)
          .toList();
    } on DioException catch (e) {
      throw ApiException(
        e.message ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    }
  }
}
