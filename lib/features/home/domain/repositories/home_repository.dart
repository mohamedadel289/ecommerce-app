import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/home/domain/entities/category.dart';

abstract class Homerepository {
  Future<Either<Failure, List<Category>>> getCategories();
}
