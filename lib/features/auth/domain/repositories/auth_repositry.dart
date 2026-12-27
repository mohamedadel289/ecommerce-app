import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/auth/domain/entities/login_data.dart';
import 'package:ecommerce/features/auth/domain/entities/register_data.dart';

abstract class AuthRepositry {
  Future<Either<Failure, void>> register(RegisterData data);
  Future<Either<Failure, void>> login(LoginData data);
}
