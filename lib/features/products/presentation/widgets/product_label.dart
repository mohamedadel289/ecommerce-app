import 'package:ecommerce/core/resources/color_manager.dart';
import 'package:ecommerce/core/resources/styles_manager.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ProductLabel extends StatelessWidget {
  const ProductLabel({required this.name, required this.price});

  final String name;
  final String price;

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            name,
            style: getMediumStyle(
              color: ColorManager.brandAccent,
            ).copyWith(fontSize: 18.sp),
          ),
        ),
        Text(
          price,
          style: getMediumStyle(
            color: ColorManager.brandAccent,
          ).copyWith(fontSize: 18.sp),
        ),
      ],
    );
  }
}
