import 'package:dio/dio.dart';
import 'package:ecommerce/core/constants/constants.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/features/products/data/data_sources/product_remote_data_source.dart';
import 'package:ecommerce/features/products/data/models/product_response/product_response.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ProductRemoteDataSource)
class ProductApiRemoteDataSource implements ProductRemoteDataSource {
  final Dio dio;

  ProductApiRemoteDataSource({required this.dio});
  @override
  Future<List<ProductResponse>> getProducts({int? categoryId}) async {
    try {
      final response = await dio.get(
        APIConstants.productsEndpoint,
        queryParameters: {
          'per_page': 100,
          if (categoryId != null) 'category': categoryId,
        },
      );
      return (response.data as List)
          .map((json) => ProductResponse.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (exception) {
      throw RemoteException.fromDio(exception, 'Failed to fetch products');
    }
  }
}
