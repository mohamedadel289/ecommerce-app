import 'package:ecommerce/features/home/data/models/categories_response.dart';
import 'package:ecommerce/features/home/domain/entities/category.dart';

extension CategoryMapper on CategoriesResponse {
  Category toEntity() {
    return Category(
      id: id,
      name: name.replaceAll('&amp;', '&'),
      image: image,
      parent: parent,
    );
  }
}
