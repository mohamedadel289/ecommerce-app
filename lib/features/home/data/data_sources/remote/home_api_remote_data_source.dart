import 'package:dio/dio.dart';
import 'package:ecommerce/core/constants/constants.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/features/home/data/data_sources/remote/home_remote_data_source.dart';
import 'package:ecommerce/features/home/data/models/categories_response.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: HomeRemoteDataSource)
class HomeApiRemoteDataSource implements HomeRemoteDataSource {
  final Dio dio;
  HomeApiRemoteDataSource({required this.dio});
  @override
  Future<List<CategoriesResponse>> getCategories() async {
    try {
      final response = await dio.get(
        APIConstants.categoriesEndpoint,
        queryParameters: {'per_page': 100},
      );
      return (response.data as List)
          .map(
            (json) => CategoriesResponse.fromJson(json as Map<String, dynamic>),
          )
          .toList();
    } catch (exception) {
      throw RemoteException.fromDio(exception, 'Failed to load categories.');
    }
  }
}
