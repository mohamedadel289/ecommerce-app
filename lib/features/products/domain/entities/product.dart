class Product {
  final int id;
  final String name;
  final double price;
  final String description;
  final List<String> images;
  final double regularPrice;
  final bool onSale;
  final String currencyCode;
  final String averageRating;
  final int reviewCount;
  final bool isInStock;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.images,
    required this.regularPrice,
    required this.onSale,
    required this.currencyCode,
    required this.averageRating,
    required this.reviewCount,
    required this.isInStock,
  });
}
