import 'package:ecommerce/features/auth/data/models/register_response/data.dart';

class RegisterResponse {
  final bool success;
  final Data data;

  const RegisterResponse({required this.success, required this.data});

  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    return RegisterResponse(
      success: json['success'] as bool,
      data: Data.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() => {'success': success, 'data': data.toJson()};
}
