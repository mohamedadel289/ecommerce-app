class LoginResponse {
  final bool success;
  final String token;

  const LoginResponse({required this.success, required this.token});

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
    success: json['success'] as bool,
    token: json['data']['jwt'] as String,
  );
}
