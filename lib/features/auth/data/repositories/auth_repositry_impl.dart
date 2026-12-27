import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:ecommerce/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:ecommerce/features/auth/data/mappers/auth_mappers.dart';
import 'package:ecommerce/features/auth/data/models/login_request.dart';
import 'package:ecommerce/features/auth/domain/entities/login_data.dart';
import 'package:ecommerce/features/auth/domain/entities/register_data.dart';
import 'package:ecommerce/features/auth/domain/repositories/auth_repositry.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepositry)
class AuthRepositryImpl implements AuthRepositry {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  const AuthRepositryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, void>> register(RegisterData data) async {
    try {
      await remoteDataSource.register(data.toModel);
      final loginResponse = await remoteDataSource.login(
        LoginRequest(email: data.email, password: data.password),
      );
      await localDataSource.saveToken(loginResponse.token);
      return const Right(null);
    } on AppException catch (exception) {
      return Left(Failure(exception.message));
    }
  }

  @override
  Future<Either<Failure, void>> login(LoginData data) async {
    try {
      final response = await remoteDataSource.login(data.toModel);
      await localDataSource.saveToken(response.token);
      return const Right(null);
    } on AppException catch (exception) {
      return Left(Failure(exception.message));
    }
  }
}
