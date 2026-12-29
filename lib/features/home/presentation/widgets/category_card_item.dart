import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce/core/resources/assets_manager.dart';
import 'package:ecommerce/core/resources/color_manager.dart';
import 'package:ecommerce/core/resources/font_manager.dart';
import 'package:ecommerce/core/resources/styles_manager.dart';
import 'package:ecommerce/core/resources/values_manager.dart';
import 'package:ecommerce/core/routes/routes.dart';
import 'package:ecommerce/features/home/domain/entities/category.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class CategoryCardItem extends StatelessWidget {
  final Category category;

  const CategoryCardItem({required this.category});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: Insets.s16.h),
      height: 115.h,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Sizes.s12.r),
        child: Stack(
          children: [
            (category.image != null && category.image!.isNotEmpty)
                ? CachedNetworkImage(
                    imageUrl: category.image!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    errorWidget: (context, url, error) => Image.asset(
                      ImageAssets.categoryCardImage,
                      fit: BoxFit.cover,
                    ),
                  )
                : Image.asset(
                    ImageAssets.categoryCardImage,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
            Positioned.fill(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Insets.s18.w,
                  vertical: Insets.s8.h,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Flexible(
                            child: Text(
                              category.name,
                              style: getBoldStyle(
                                color: ColorManager.text,
                                fontSize: FontSize.s16,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          SizedBox(
                            width: 110.w,
                            height: 35.h,
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.of(context).pushNamed(
                                  Routes.products,
                                  arguments: category.id,
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                fixedSize: Size(120.w, 30.h),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 5.w,
                                  vertical: 0,
                                ),
                                backgroundColor: ColorManager.primary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                              ),
                              child: Text(
                                'Shop Now',
                                style: getRegularStyle(
                                  color: ColorManager.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
