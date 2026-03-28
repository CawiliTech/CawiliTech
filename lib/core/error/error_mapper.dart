import 'package:dio/dio.dart';

import 'app_exception.dart';

class ErrorMapper {
  ErrorMapper._();

  static AppException fromObject(Object error) {
    if (error is AppException) return error;
    if (error is DioException) {
      final statusCode = error.response?.statusCode;
      final message = switch (error.type) {
        DioExceptionType.connectionTimeout => 'Muunganisho umechukua muda mrefu. Jaribu tena.',
        DioExceptionType.receiveTimeout => 'Seva haijajibu kwa wakati.',
        DioExceptionType.connectionError => 'Hakuna intaneti. Tafadhali angalia mtandao wako.',
        _ => 'Hitilafu imetokea. Tafadhali jaribu tena.',
      };
      return AppException(message, code: statusCode?.toString());
    }
    return const AppException('Hitilafu isiyotarajiwa imetokea.');
  }
}
