import 'package:ecommerce/features/products/domain/use_cases/get_products_use_case.dart';
import 'package:ecommerce/features/products/presentation/cubit/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ProductCubit extends Cubit<ProductState> {
  ProductCubit(this.getProductsUseCase) : super(ProductInitial());
  final GetProductsUseCase getProductsUseCase;
  Future<void> getProducts({int? categoryId}) async {
    emit(ProductLoading());
    final result = await getProductsUseCase(categoryId: categoryId);
    result.fold(
      (failure) => emit(GetProductsFailure(message: failure.message)),
      (products) => emit(GetProductsSuccess(products: products)),
    );
  }
}
