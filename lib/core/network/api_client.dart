import 'package:dio/dio.dart';

import '../config/env.dart';
import '../security/token_manager.dart';

class ApiClient {
  ApiClient(this._tokenManager) {
    _dio = Dio(
      BaseOptions(
        baseUrl: Env.apiBaseUrl,
        connectTimeout: Env.networkTimeout,
        receiveTimeout: Env.networkTimeout,
      ),
    )..interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) async {
            final token = await _tokenManager.getAccessToken();
            if (token != null && token.isNotEmpty) {
              options.headers['Authorization'] = 'Bearer $token';
            }
            handler.next(options);
          },
        ),
      );
  }

  late final Dio _dio;
  final TokenManager _tokenManager;

  Future<Response<dynamic>> get(String path, {Map<String, dynamic>? query}) => _retry(() => _dio.get(path, queryParameters: query));

  Future<Response<dynamic>> post(String path, {Object? data}) => _retry(() => _dio.post(path, data: data));

  Future<Response<dynamic>> put(String path, {Object? data}) => _retry(() => _dio.put(path, data: data));

  Future<Response<dynamic>> delete(String path, {Object? data}) => _retry(() => _dio.delete(path, data: data));

  Future<Response<dynamic>> _retry(Future<Response<dynamic>> Function() action) async {
    try {
      return await action();
    } on DioException catch (error) {
      final retryable = error.type == DioExceptionType.connectionError ||
          error.type == DioExceptionType.connectionTimeout ||
          (error.response?.statusCode ?? 0) >= 500;
      if (retryable) {
        await Future<void>.delayed(const Duration(milliseconds: 400));
        return action();
      }
      rethrow;
    }
  }
}
