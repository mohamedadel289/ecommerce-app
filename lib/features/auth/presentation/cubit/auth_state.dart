import 'package:ecommerce/features/auth/data/models/user_model.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class RegisterLoading extends AuthState {}

class RegisterSuccess extends AuthState {
  final UserModel user;
  RegisterSuccess(this.user);
}

class RegisterFailure extends AuthState {
  final String error;
  RegisterFailure(this.error);

  @override
  String toString() => 'RegisterFailure(error: $error)';
}

class LoginLoading extends AuthState {}

class LoginSuccess extends AuthState {
  final UserModel user;
  LoginSuccess(this.user);
}

class LoginFailure extends AuthState {
  final String error;
  LoginFailure(this.error);

  @override
  String toString() => 'LoginFailure(error: $error)';
}
