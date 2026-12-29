import 'package:ecommerce/features/home/data/models/categories_response.dart';

abstract class HomeRemoteDataSource {
  Future<List<CategoriesResponse>> getCategories();
}
