import 'package:ecommerce/core/constants/constants.dart';
import 'package:ecommerce/features/products/data/models/product_response/product_response.dart';
import 'package:ecommerce/features/products/domain/entities/product.dart';

extension ProductModelMapper on ProductResponse {
  Product get toEntity {
    return Product(
      id: id ?? 0,
      name: name ?? '',
      price: (double.tryParse(prices?.price ?? '0') ?? 0.0) / 100,
      description: (description ?? '')
          .replaceAll(RegExp(r'<[^>]*>'), '')
          .trim(),
      images: (images ?? [])
          .map((image) => _resolveImageUrl(image.src))
          .whereType<String>()
          .toList(),
      regularPrice: (double.tryParse(prices?.regularPrice ?? '0') ?? 0.0) / 100,
      onSale: onSale ?? false,
      currencyCode: prices?.currencyCode ?? 'EGP',
      averageRating: averageRating ?? '0',
      reviewCount: reviewCount ?? 0,
      isInStock: isInStock ?? false,
    );
  }

  String? _resolveImageUrl(String? rawUrl) {
    if (rawUrl == null || rawUrl.isEmpty) return null;
    if (rawUrl.startsWith('/')) return '${APIConstants.siteURL}$rawUrl';
    return rawUrl.replaceFirst('http://', 'https://');
  }
}
