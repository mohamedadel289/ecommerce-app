import 'package:ecommerce/core/resources/assets_manager.dart';
import 'package:ecommerce/core/resources/color_manager.dart';
import 'package:ecommerce/core/resources/font_manager.dart';
import 'package:ecommerce/core/resources/styles_manager.dart';
import 'package:ecommerce/core/resources/values_manager.dart';
import 'package:ecommerce/features/home/domain/entities/category.dart';
import 'package:ecommerce/features/home/presentation/widgets/category_card_item.dart';
import 'package:ecommerce/features/home/presentation/widgets/sub_category_item.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class SubCategoriesList extends StatelessWidget {
  final Category selectedCategory;
  final List<Category> subCategories;
  const SubCategoriesList({
    required this.subCategories,
    required this.selectedCategory,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 2,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Text(
              selectedCategory.name,
              style: getBoldStyle(
                color: ColorManager.primary,
                fontSize: FontSize.s14,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: CategoryCardItem(category: selectedCategory),
          ),
          SliverGrid(
            delegate: SliverChildBuilderDelegate(
              childCount: subCategories.length,
              (_, index) => SubCategoryItem(
                subCategories[index].name,
                subCategories[index].image ?? ImageAssets.subcategoryCardImage,
              ),
            ),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 0.75,
              mainAxisSpacing: Sizes.s8.h,
              crossAxisSpacing: Sizes.s8.w,
            ),
          ),
        ],
      ),
    );
  }
}
