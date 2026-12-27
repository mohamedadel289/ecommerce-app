import 'package:dio/dio.dart';

abstract class AppException implements Exception {
  final String message;

  const AppException(this.message);
}

class RemoteException extends AppException {
  const RemoteException(super.message);

  factory RemoteException.fromDio(Object exception, String fallback) {
    if (exception is DioException) {
      final data = exception.response?.data;
      if (data is Map<String, dynamic>) {
        final msg = data['data']?['message'] ?? data['message'];
        if (msg is String) return RemoteException(msg);
      }
    }
    return RemoteException(fallback);
  }
}

class LocalException extends AppException {
  const LocalException(super.message);
}
