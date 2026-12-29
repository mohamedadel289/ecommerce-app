import 'package:ecommerce/core/constants/constants.dart';
import 'package:ecommerce/features/home/data/models/categories_response.dart';
import 'package:ecommerce/features/home/domain/entities/category.dart';

extension CategoryMapper on CategoriesResponse {
  Category toEntity() {
    return Category(
      id: id,
      name: name
          .replaceAll('&amp;', '&')
          .replaceAll('&#038;', '&')
          .replaceAll('&#8217;', '’')
          .replaceAll('&#8216;', '‘')
          .replaceAll('&quot;', '"'),
      image: _resolveImageUrl(image),
      parent: parent,
    );
  }

  String? _resolveImageUrl(String? rawUrl) {
    if (rawUrl == null || rawUrl.isEmpty) return null;
    if (rawUrl.startsWith('/')) return '${APIConstants.siteURL}$rawUrl';
    return rawUrl.replaceFirst('http://', 'https://');
  }
}
