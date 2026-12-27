class UserModel {
  final String name;
  final String email;
  final String role;

  const UserModel({
    required this.name,
    required this.email,
    required this.role,
  });

  factory UserModel.fromJson(
    Map<String, dynamic> json, {
    List<dynamic>? roles,
  }) => UserModel(
    name: (json['display_name'] ?? json['name'] ?? '').toString(),
    email: (json['user_email'] ?? json['email'] ?? '').toString(),
    role: (roles != null && roles.isNotEmpty)
        ? roles.first.toString()
        : (json['role'] ?? 'customer').toString(),
  );
}
