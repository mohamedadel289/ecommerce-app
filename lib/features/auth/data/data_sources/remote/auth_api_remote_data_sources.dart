import 'package:dio/dio.dart';
import 'package:ecommerce/core/constants/constants.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:ecommerce/features/auth/data/models/login_request.dart';
import 'package:ecommerce/features/auth/data/models/login_response.dart';
import 'package:ecommerce/features/auth/data/models/register_request.dart';
import 'package:ecommerce/features/auth/data/models/register_responce.dart';

class AuthAPIRemoteDataSources implements AuthRemoteDataSource {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: APIConstants.baseURL,
      receiveDataWhenStatusError: true,
    ),
  );

  @override
  Future<LoginResponse> login(LoginRequest request) async {
    try {
      final response = await _dio.post(
        APIConstants.loginEndpoint,
        data: request.toJson(),
      );
      return LoginResponse.fromJson(response.data);
    } catch (exception) {
      String? errorMessage;
      if (exception is DioException) {
        errorMessage = exception.response?.data['message'];
      }
      throw RemoteException(errorMessage ?? 'An error occurred during login.');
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
      String? errorMessage;
      if (exception is DioException) {
        errorMessage = exception.response?.data['message'];
      }
      throw RemoteException(
        errorMessage ?? 'An error occurred during registration.',
      );
    }
  }
}
