import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/auth/domain/entities/register_data.dart';
import 'package:ecommerce/features/auth/domain/repositories/auth_repositry.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class RegisterUseCase {
  final AuthRepositry authRepository;
  const RegisterUseCase({required this.authRepository});

  Future<Either<Failure, void>> call(RegisterData data) async {
    return await authRepository.register(data);
  }
}
