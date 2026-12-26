import 'package:dio/dio.dart';
import 'package:ecommerce/core/constants/constants.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:ecommerce/features/auth/data/models/login_request.dart';
import 'package:ecommerce/features/auth/data/models/login_response.dart';
import 'package:ecommerce/features/auth/data/models/register_request.dart';
import 'package:ecommerce/features/auth/data/models/register_responce.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRemoteDataSource)
class AuthAPIRemoteDataSources implements AuthRemoteDataSource {
  final Dio _dio;
  const AuthAPIRemoteDataSources(this._dio);

  String? _extractErrorMessage(Object exception) {
    if (exception is DioException) {
      final data = exception.response?.data;
      if (data is Map<String, dynamic>) {
        final errors = data['errors'];
        if (errors is Map<String, dynamic> && errors['msg'] is String) {
          return errors['msg'] as String;
        }
        if (data['message'] is String) {
          return data['message'] as String;
        }
      }
      if (exception.type == DioExceptionType.connectionError ||
          exception.type == DioExceptionType.connectionTimeout) {
        return 'Check your internet connection and try again.';
      }
    }
    return null;
  }

  @override
  Future<LoginResponse> login(LoginRequest request) async {
    try {
      final response = await _dio.post(
        APIConstants.loginEndpoint,
        data: request.toJson(),
      );
      return LoginResponse.fromJson(response.data);
    } catch (exception) {
      throw RemoteException(
        _extractErrorMessage(exception) ?? 'An error occurred during login.',
      );
    }
  }

  @override
  Future<RegisterResponce> register(RegisterRequest request) async {
    try {
      final response = await _dio.post(
        APIConstants.registerEndpoint,
        data: request.toJson(),
      );
      return RegisterResponce.fromJson(response.data);
    } catch (exception) {
      throw RemoteException(
        _extractErrorMessage(exception) ??
            'An error occurred during registration.',
      );
    }
  }
}
