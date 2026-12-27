import 'dart:convert';

class RegisterRequest {
  final String displayName;
  final String email;
  final String password;
  final String userMeta;

  const RegisterRequest({
    required this.displayName,
    required this.email,
    required this.password,
    required this.userMeta,
  });

  Map<String, dynamic> toJson() => {
    'display_name': displayName,
    'first_name': displayName,
    'email': email,
    'password': password,
    'user_meta': jsonEncode({
      'billing_phone': userMeta,
      'first_name': displayName,
    }),
  };
}
