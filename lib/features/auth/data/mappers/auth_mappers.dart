import 'package:ecommerce/features/auth/data/models/login_request.dart';
import 'package:ecommerce/features/auth/data/models/register_request.dart';
import 'package:ecommerce/features/auth/domain/entities/login_data.dart';
import 'package:ecommerce/features/auth/domain/entities/register_data.dart';

extension LoginRequestMapper on LoginData {
  LoginRequest get toModel => LoginRequest(email: email, password: password);
}

extension RegisterRequestMapper on RegisterData {
  RegisterRequest get toModel => RegisterRequest(
    displayName: name,
    email: email,
    password: password,
    userMeta: phone,
  );
}
