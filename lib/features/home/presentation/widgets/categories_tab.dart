import 'package:ecommerce/core/resources/values_manager.dart';
import 'package:ecommerce/features/home/presentation/cubit/home_cubit.dart';
import 'package:ecommerce/features/home/presentation/cubit/home_state.dart';
import 'package:ecommerce/features/home/presentation/widgets/categories_list.dart';
import 'package:ecommerce/features/home/presentation/widgets/sub_categories_list.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class CategoriesTab extends StatefulWidget {
  const CategoriesTab();

  @override
  State<CategoriesTab> createState() => _CategoriesTabState();
}

class _CategoriesTabState extends State<CategoriesTab> {
  int selectedCategoryIndex = 0;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, Homestate>(
      builder: (context, state) {
        if (state is HomeLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is GetCategoriesFailure) {
          return Center(child: Text(state.message));
        } else if (state is GetCategoriesSuccess) {
          final categories = state.categories
              .where((category) => category.parent == 0)
              .toList();
          if (categories.isEmpty) {
            return const Center(child: Text('No categories available'));
          }
          final subCategories = state.categories
              .where(
                (category) =>
                    category.parent == categories[selectedCategoryIndex].id,
              )
              .toList();

          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Insets.s12.w,
              vertical: Insets.s12.h,
            ),
            child: Row(
              children: [
                CategoriesList(
                  onItemClick: (index) {
                    setState(() {
                      selectedCategoryIndex = index;
                    });
                  },
                  selectedIndex: selectedCategoryIndex,
                  categories: categories,
                ),
                SizedBox(width: Sizes.s16.w),
                SubCategoriesList(
                  subCategories: subCategories,
                  selectedCategory: categories[selectedCategoryIndex],
                ),
              ],
            ),
          );
        }
        return const SizedBox();
      },
    );
  }
}
