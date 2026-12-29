import 'package:ecommerce/core/resources/color_manager.dart';
import 'package:ecommerce/core/resources/values_manager.dart';
import 'package:ecommerce/features/home/domain/entities/category.dart';
import 'package:ecommerce/features/home/presentation/widgets/category_text_item.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class CategoriesList extends StatelessWidget {
  const CategoriesList({
    required this.categories,
    required this.onItemClick,
    required this.selectedIndex,
  });
  final int selectedIndex;
  final List<Category> categories;
  final void Function(int) onItemClick;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: ColorManager.containerGray,
          border: BorderDirectional(
            top: BorderSide(
              width: Sizes.s2,
              color: ColorManager.primary.withValues(alpha: 0.3),
            ),
            start: BorderSide(
              width: Sizes.s2,
              color: ColorManager.primary.withValues(alpha: 0.3),
            ),
            bottom: BorderSide(
              width: Sizes.s2,
              color: ColorManager.primary.withValues(alpha: 0.3),
            ),
          ),
          borderRadius: BorderRadiusDirectional.only(
            topStart: Radius.circular(Sizes.s12.r),
            bottomStart: Radius.circular(Sizes.s12.r),
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadiusDirectional.only(
            topStart: Radius.circular(Sizes.s12.r),
            bottomStart: Radius.circular(Sizes.s12.r),
          ),
          child: ListView.builder(
            itemCount: categories.length,
            itemBuilder: (_, index) => CategoryTextItem(
              index,
              categories[index].name,
              selectedIndex == index,
              onItemClick,
            ),
          ),
        ),
      ),
    );
  }
}
