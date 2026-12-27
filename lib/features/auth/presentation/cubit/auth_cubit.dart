import 'package:ecommerce/features/auth/domain/entities/login_data.dart';
import 'package:ecommerce/features/auth/domain/entities/register_data.dart';
import 'package:ecommerce/features/auth/domain/use_cases/login_use_case.dart';
import 'package:ecommerce/features/auth/domain/use_cases/register_use_case.dart';
import 'package:ecommerce/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@Injectable()
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._loginUseCase, this._registerUseCase) : super(AuthInitial());
  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;

  Future<void> register(RegisterData data) async {
    emit(RegisterLoading());
    final result = await _registerUseCase(data);
    result.fold(
      (failure) => emit(RegisterFailure(failure.message)),
      (user) => emit(RegisterSuccess()),
    );
  }

  Future<void> login(LoginData data) async {
    emit(LoginLoading());
    final result = await _loginUseCase(data);
    result.fold(
      (failure) => emit(LoginFailure(failure.message)),
      (user) => emit(LoginSuccess()),
    );
  }
}
