import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/home/domain/entities/category.dart';
import 'package:ecommerce/features/home/domain/repositories/home_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetCategoriesUseCase {
  final Homerepository repository;
  GetCategoriesUseCase({required this.repository});
  Future<Either<Failure, List<Category>>> call() async {
    return await repository.getCategories();
  }
}
