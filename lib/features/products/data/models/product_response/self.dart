import 'package:ecommerce/features/products/data/models/product_response/target_hints.dart';

class Self {
  final String? href;
  final TargetHints? targetHints;

  const Self({this.href, this.targetHints});

  factory Self.fromJson(Map<String, dynamic> json) => Self(
    href: json['href'] as String?,
    targetHints: json['targetHints'] == null
        ? null
        : TargetHints.fromJson(json['targetHints'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'href': href,
    'targetHints': targetHints?.toJson(),
  };
}
