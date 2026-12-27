import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:ecommerce/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:ecommerce/features/auth/data/models/login_request.dart';
import 'package:ecommerce/features/auth/data/models/register_request.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AuthRepositry {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;
  const AuthRepositry({
    required this.remoteDataSource,
    required this.localDataSource,
  });
  Future<Either<Failure, void>> register(RegisterRequest request) async {
    try {
      await remoteDataSource.register(request);
      final loginResponse = await remoteDataSource.login(
        LoginRequest(email: request.email, password: request.password),
      );
      await localDataSource.saveToken(loginResponse.token);
      return const Right(null);
    } on AppException catch (exception) {
      return Left(Failure(exception.message));
    }
  }

  Future<Either<Failure, void>> login(LoginRequest request) async {
    try {
      final response = await remoteDataSource.login(request);
      await localDataSource.saveToken(response.token);
      return const Right(null);
    } on AppException catch (exception) {
      return Left(Failure(exception.message));
    }
  }
}
