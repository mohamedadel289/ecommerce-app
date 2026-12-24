import 'package:ecommerce/features/auth/data/models/user_model.dart';

class RegisterResponce {
  final String message;
  final UserModel user;
  final String token;

  const RegisterResponce({
    required this.message,
    required this.user,
    required this.token,
  });

  factory RegisterResponce.fromJson(Map<String, dynamic> json) {
    return RegisterResponce(
      message: json['message'] as String,
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
      token: json['token'] as String,
    );
  }
}
