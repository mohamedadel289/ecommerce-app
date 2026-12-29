import 'package:ecommerce/features/home/domain/use_cases/get_categories_use_case.dart';
import 'package:ecommerce/features/home/presentation/cubit/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class HomeCubit extends Cubit<Homestate> {
  HomeCubit(this.getCategoriesUseCase) : super(HomeInitial());
  final GetCategoriesUseCase getCategoriesUseCase;

  Future<void> getCategories() async {
    emit(HomeLoading());
    final result = await getCategoriesUseCase();
    result.fold(
      (failure) => emit(GetCategoriesFailure(message: failure.message)),
      (categories) => emit(GetCategoriesSuccess(categories: categories)),
    );
  }
}
