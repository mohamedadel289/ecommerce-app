import 'package:ecommerce/features/products/domain/entities/product.dart';

abstract class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class GetProductsSuccess extends ProductState {
  final List<Product> products;
  GetProductsSuccess({required this.products});
}

class GetProductsFailure extends ProductState {
  final String message;
  GetProductsFailure({required this.message});

  @override
  String toString() => 'GetProductsFailure(message: $message)';
}
