import 'package:dio/dio.dart';

import 'endpoints.dart';

class ApiClient {
  final Dio _dio;

  ApiClient._(this._dio);

  factory ApiClient() {
    final dio = Dio(
      BaseOptions(
        baseUrl: Endpoints.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 15),
        headers: const {
          'Content-Type': 'application/json',
          'X-Client': 'sathyam-flutter',
          'X-PWA': '1',
        },
      ),
    );
    return ApiClient._(dio);
  }

  Dio get dio => _dio;
}
