class Related {
  final bool? embeddable;
  final String? href;

  const Related({this.embeddable, this.href});

  factory Related.fromJson(Map<String, dynamic> json) => Related(
    embeddable: json['embeddable'] as bool?,
    href: json['href'] as String?,
  );

  Map<String, dynamic> toJson() => {'embeddable': embeddable, 'href': href};
}
