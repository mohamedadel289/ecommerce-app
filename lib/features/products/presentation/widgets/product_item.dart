import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce/core/resources/color_manager.dart';
import 'package:ecommerce/core/resources/styles_manager.dart';
import 'package:ecommerce/core/routes/routes.dart';
import 'package:ecommerce/core/widgets/heart_button.dart';
import 'package:ecommerce/features/products/domain/entities/product.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ProductItem extends StatelessWidget {
  final Product product;
  const ProductItem({required this.product});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final Size screenSize = MediaQuery.sizeOf(context);

    return InkWell(
      onTap: () => Navigator.of(
        context,
      ).pushNamed(Routes.productDetails, arguments: product),
      child: Container(
        width: screenSize.width * 0.4,
        height: screenSize.height * 0.3,
        decoration: BoxDecoration(
          color: ColorManager.cardBg,
          border: Border.all(
            color: ColorManager.brandAccent.withValues(alpha: 0.25),
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 5,
              child: Stack(
                alignment: AlignmentDirectional.center,
                children: [
                  Container(
                    width: double.infinity,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3EAE2),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(14.r),
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(14.r),
                      ),
                      child: product.images.isNotEmpty
                          ? CachedNetworkImage(
                              imageUrl: product.images.first,
                              width: screenSize.width,
                              height: double.infinity,
                              fit: BoxFit.contain,
                              errorWidget: (context, url, error) => Icon(
                                Icons.image_not_supported_outlined,
                                color: ColorManager.brandAccent,
                              ),
                            )
                          : Icon(
                              Icons.image_outlined,
                              color: ColorManager.brandAccent,
                            ),
                    ),
                  ),
                  PositionedDirectional(
                    top: screenSize.height * 0.01,
                    end: screenSize.width * 0.02,
                    child: HeartButton(onTap: () {}),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: getMediumStyle(
                        color: ColorManager.text,
                        fontSize: 14.sp,
                      ),
                    ),
                    SizedBox(height: screenSize.height * 0.002),
                    Text(
                      product.description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: getRegularStyle(
                        color: ColorManager.text.withValues(alpha: 0.75),
                        fontSize: 13.sp,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            '${product.currencyCode} ${product.price.toStringAsFixed(0)}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: getMediumStyle(
                              color: ColorManager.text,
                              fontSize: 14.sp,
                            ),
                          ),
                        ),
                        if (product.onSale &&
                            product.regularPrice > product.price) ...[
                          SizedBox(width: 8.w),
                          Text(
                            product.regularPrice.toStringAsFixed(0),
                            style: getTextWithLine(),
                          ),
                        ],
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Text(
                          'Review (${product.averageRating})',
                          style: getRegularStyle(
                            color: ColorManager.text,
                            fontSize: 12.sp,
                          ),
                        ),
                        Icon(
                          Icons.star_rate_rounded,
                          color: ColorManager.starRate,
                          size: 18.sp,
                        ),
                        const Spacer(),
                        InkWell(
                          onTap: () {},
                          child: Container(
                            height: 28.h,
                            width: 28.w,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: ColorManager.primary,
                            ),
                            child: Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 18.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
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
