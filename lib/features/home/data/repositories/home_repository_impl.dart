import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/home/data/data_sources/remote/home_remote_data_source.dart';
import 'package:ecommerce/features/home/data/mappers/category_mapper.dart';
import 'package:ecommerce/features/home/domain/entities/category.dart';
import 'package:ecommerce/features/home/domain/repositories/home_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: Homerepository)
class HomeRepositoryImpl implements Homerepository {
  final HomeRemoteDataSource remoteDataSource;
  const HomeRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Category>>> getCategories() async {
    try {
      final respnse = await remoteDataSource.getCategories();
      final categories = respnse
          .map((category) => category.toEntity())
          .toList();
      return Right(categories);
    } on AppException catch (exception) {
      return Left(Failure(exception.message));
    }
  }
}
