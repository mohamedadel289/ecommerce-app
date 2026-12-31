class AddToCart {
  final String? text;
  final String? description;
  final String? url;
  final String? singleText;
  final int? minimum;
  final int? maximum;
  final int? multipleOf;

  const AddToCart({
    this.text,
    this.description,
    this.url,
    this.singleText,
    this.minimum,
    this.maximum,
    this.multipleOf,
  });

  factory AddToCart.fromJson(Map<String, dynamic> json) => AddToCart(
    text: json['text'] as String?,
    description: json['description'] as String?,
    url: json['url'] as String?,
    singleText: json['single_text'] as String?,
    minimum: json['minimum'] as int?,
    maximum: json['maximum'] as int?,
    multipleOf: json['multiple_of'] as int?,
  );

  Map<String, dynamic> toJson() => {
    'text': text,
    'description': description,
    'url': url,
    'single_text': singleText,
    'minimum': minimum,
    'maximum': maximum,
    'multiple_of': multipleOf,
  };
}
