class TargetHints {
  final List<String>? allow;

  const TargetHints({this.allow});

  factory TargetHints.fromJson(Map<String, dynamic> json) => TargetHints(
    allow: (json['allow'] as List<dynamic>?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {'allow': allow};
}
