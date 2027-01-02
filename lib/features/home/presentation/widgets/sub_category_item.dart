import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce/core/resources/assets_manager.dart';
import 'package:ecommerce/core/resources/color_manager.dart';
import 'package:ecommerce/core/resources/styles_manager.dart';
import 'package:ecommerce/core/resources/values_manager.dart';
import 'package:ecommerce/core/routes/routes.dart';
import 'package:ecommerce/features/home/domain/entities/category.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class SubCategoryItem extends StatelessWidget {
  final Category category;

  const SubCategoryItem({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final image = category.image ?? ImageAssets.subcategoryCardImage;
    return InkWell(
      onTap: () => Navigator.of(
        context,
      ).pushNamed(Routes.products, arguments: category.id),
      overlayColor: WidgetStateProperty.all(Colors.transparent),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Sizes.s12.r),
                border: Border.all(
                  color: ColorManager.brandAccent.withValues(alpha: 0.4),
                  width: Sizes.s2,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(Sizes.s10.r),
                child: image.startsWith('http')
                    ? CachedNetworkImage(
                        imageUrl: image,
                        fit: BoxFit.cover,
                        errorWidget: (context, url, error) => Image.asset(
                          ImageAssets.subcategoryCardImage,
                          fit: BoxFit.cover,
                        ),
                      )
                    : Image.asset(image, fit: BoxFit.cover),
              ),
            ),
          ),
          SizedBox(height: 4.h),
          Expanded(
            child: AutoSizeText(
              category.name,
              maxLines: 2,
              minFontSize: 9,
              wrapWords: false,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: getRegularStyle(color: ColorManager.brandAccent),
            ),
          ),
        ],
      ),
    );
  }
}
