import 'package:ecommerce/core/resources/assets_manager.dart';
import 'package:ecommerce/core/resources/color_manager.dart';
import 'package:ecommerce/core/resources/styles_manager.dart';
import 'package:ecommerce/core/routes/routes.dart';
import 'package:ecommerce/core/widgets/custom_elevated_button.dart';
import 'package:ecommerce/core/widgets/product_counter.dart';
import 'package:ecommerce/features/products/domain/entities/product.dart';
import 'package:ecommerce/features/products/presentation/widgets/product_description.dart';
import 'package:ecommerce/features/products/presentation/widgets/product_image.dart';
import 'package:ecommerce/features/products/presentation/widgets/product_label.dart';
import 'package:ecommerce/features/products/presentation/widgets/product_rating.dart';
import 'package:ecommerce/features/products/presentation/widgets/product_slider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ProductDetails extends StatefulWidget {
  const ProductDetails();

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final fgColor = ColorManager.brandAccent;
    final product = ModalRoute.of(context)?.settings.arguments as Product?;
    final totalPrice = (product?.price ?? 0) * _quantity;

    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: fgColor),
        centerTitle: true,
        title: Text(
          'Product Details',
          style: getMediumStyle(
            color: ColorManager.appBarTitle,
          ).copyWith(fontSize: 20.sp),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: ImageIcon(
              const AssetImage(IconsAssets.search),
              color: fgColor,
            ),
          ),
          IconButton(
            onPressed: () => Navigator.of(context).pushNamed(Routes.cart),
            icon: Icon(
              Icons.shopping_cart_outlined,
              color: fgColor,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsDirectional.only(
            start: 16.w,
            end: 16.w,
            bottom: 50.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (product!.images.isNotEmpty)
                ProductSlider(
                  items: product.images
                      .map((image) => ProductImage(imageUrl: image))
                      .toList(),
                  initialIndex: 0,
                ),
              SizedBox(height: 24.h),
              ProductLabel(
                name: product.name,
                price:
                    '${product.currencyCode} ${product.price.toStringAsFixed(0)}',
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: ProductRating(
                      buyers: '${product.reviewCount}',
                      rating:
                          '${product.averageRating} (${product.reviewCount})',
                    ),
                  ),
                  ProductCounter(
                    initialValue: _quantity,
                    onIncrement: (value) {
                      _quantity = value;
                      setState(() {});
                    },
                    onDecrement: (value) {
                      _quantity = value;
                      setState(() {});
                    },
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              ProductDescription(description: product.description),
              SizedBox(height: 48.h),
              Row(
                children: [
                  Column(
                    children: [
                      Text(
                        'Total price',
                        style: getMediumStyle(
                          color: fgColor.withValues(alpha: .7),
                        ).copyWith(fontSize: 18.sp),
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        '${product.currencyCode} ${totalPrice.toStringAsFixed(0)}',
                        style: getMediumStyle(
                          color: ColorManager.appBarTitle,
                        ).copyWith(fontSize: 18.sp),
                      ),
                    ],
                  ),
                  SizedBox(width: 33.w),
                  Expanded(
                    child: CustomElevatedButton(
                      label: 'Add to cart',
                      onTap: () {},
                      prefixIcon: const Icon(
                        Icons.add_shopping_cart_outlined,
                        color: ColorManager.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
