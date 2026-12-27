import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/auth/domain/entities/login_data.dart';
import 'package:ecommerce/features/auth/domain/repositories/auth_repositry.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class LoginUseCase {
  final AuthRepositry authRepository;
  const LoginUseCase({required this.authRepository});

  Future<Either<Failure, void>> call(LoginData data) async {
    return await authRepository.login(data);
  }
}
