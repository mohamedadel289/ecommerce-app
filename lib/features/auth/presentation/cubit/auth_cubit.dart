import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/features/auth/data/models/login_request.dart';
import 'package:ecommerce/features/auth/data/models/register_request.dart';
import 'package:ecommerce/features/auth/data/repositories/auth_repositry.dart';
import 'package:ecommerce/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  final AuthRepositry _authRepository = AuthRepositry();

  Future<void> register(RegisterRequest request) async {
    try {
      emit(RegisterLoading());
      final user = await _authRepository.register(request);
      emit(RegisterSuccess(user));
    } on AppException catch (e) {
      emit(RegisterFailure(e.toString()));
    }
  }

  Future<void> login(LoginRequest request) async {
    try {
      emit(LoginLoading());
      final user = await _authRepository.login(request);
      emit(LoginSuccess(user));
    } on AppException catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }
}
