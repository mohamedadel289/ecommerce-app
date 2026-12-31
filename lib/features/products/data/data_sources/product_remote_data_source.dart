import 'package:ecommerce/features/products/data/models/product_response/product_response.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductResponse>> getProducts({int? categoryId});
}
