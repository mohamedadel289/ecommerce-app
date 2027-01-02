import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce/core/resources/color_manager.dart';
import 'package:ecommerce/core/resources/styles_manager.dart';
import 'package:ecommerce/core/routes/routes.dart';
import 'package:ecommerce/features/home/domain/entities/category.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class CategoryItem extends StatelessWidget {
  final Category category;
  const CategoryItem({required this.category});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return GestureDetector(
      onTap: () => Navigator.of(
        context,
      ).pushNamed(Routes.products, arguments: category.id),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(100.r),
            child: Container(
              height: 100.h,
              width: 100.w,
              decoration: const BoxDecoration(shape: BoxShape.circle),
              child: (category.image != null && category.image!.isNotEmpty)
                  ? CachedNetworkImage(
                      imageUrl: category.image!,
                      fit: BoxFit.cover,
                      errorWidget: (context, url, error) => const Icon(
                        Icons.image_not_supported_outlined,
                        color: ColorManager.primary,
                      ),
                    )
                  : const Icon(
                      Icons.category_outlined,
                      color: ColorManager.primary,
                    ),
            ),
          ),
          SizedBox(height: 8.h),
          Flexible(
            child: Text(
              category.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: getRegularStyle(
                color: ColorManager.darkBlue,
                fontSize: 14.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
