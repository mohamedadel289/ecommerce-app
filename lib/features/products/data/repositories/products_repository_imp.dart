import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/products/data/data_sources/product_remote_data_source.dart';
import 'package:ecommerce/features/products/data/mappers/product_model.dart';
import 'package:ecommerce/features/products/domain/entities/product.dart';
import 'package:ecommerce/features/products/domain/repositories/products_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ProductsRepository)
class ProductsRepositoryImp implements ProductsRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductsRepositoryImp({required this.remoteDataSource});
  @override
  Future<Either<Failure, List<Product>>> getProducts({int? categoryId}) async {
    try {
      final response = await remoteDataSource.getProducts(
        categoryId: categoryId,
      );

      return Right(response.map((product) => product.toEntity).toList());
    } on AppException catch (exception) {
      return Left(Failure(exception.message));
    }
  }
}
