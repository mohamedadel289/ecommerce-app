class StockAvailability {
  final String? text;
  final String? stockAvailabilityClass;

  const StockAvailability({this.text, this.stockAvailabilityClass});

  factory StockAvailability.fromJson(Map<String, dynamic> json) {
    return StockAvailability(
      text: json['text'] as String?,
      stockAvailabilityClass: json['class'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'text': text,
    'class': stockAvailabilityClass,
  };
}
