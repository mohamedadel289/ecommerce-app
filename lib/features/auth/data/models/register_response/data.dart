class Data {
  final int? id;
  final String? login;
  final String? nicename;
  final String? email;
  final String? url;
  final String? registered;
  final String? status;
  final String? displayName;
  final int? level;
  final List<String>? roles;

  const Data({
    this.id,
    this.login,
    this.nicename,
    this.email,
    this.url,
    this.registered,
    this.status,
    this.displayName,
    this.level,
    this.roles,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json['id'] as int?,
    login: json['login'] as String?,
    nicename: json['nicename'] as String?,
    email: json['email'] as String?,
    url: json['url'] as String?,
    registered: json['registered'] as String?,
    status: json['status'] as String?,
    displayName: json['display_name'] as String?,
    level: json['level'] as int?,
    roles: (json['roles'] as List<dynamic>?)?.map((e) => e as String).toList(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'login': login,
    'nicename': nicename,
    'email': email,
    'url': url,
    'registered': registered,
    'status': status,
    'display_name': displayName,
    'level': level,
    'roles': roles,
  };
}
