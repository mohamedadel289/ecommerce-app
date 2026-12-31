import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/products/domain/entities/product.dart';
import 'package:ecommerce/features/products/domain/repositories/products_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class GetProductsUseCase {
  final ProductsRepository repository;

  GetProductsUseCase({required this.repository});
  Future<Either<Failure, List<Product>>> call({int? categoryId}) =>
      repository.getProducts(categoryId: categoryId);
}
