import 'package:ecommerce/features/home/domain/entities/category.dart';

abstract class Homestate {}

class HomeInitial extends Homestate {}

class HomeLoading extends Homestate {}

class GetCategoriesSuccess extends Homestate {
  final List<Category> categories;
  GetCategoriesSuccess({required this.categories});
}

class GetCategoriesFailure extends Homestate {
  final String message;
  GetCategoriesFailure({required this.message});

  @override
  String toString() => 'GetCategoriesFailure(message: $message)';
}
