import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce/core/widgets/heart_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ProductImage extends StatelessWidget {
  final String imageUrl;
  final void Function()? onTap;

  const ProductImage({required this.imageUrl, this.onTap});

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      imageBuilder: (_, image) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        height: 380.h,
        decoration: BoxDecoration(
          color: const Color(0xFFF3EAE2),
          image: DecorationImage(image: image, fit: BoxFit.contain),
          borderRadius: BorderRadius.circular(15.r),
        ),
        alignment: AlignmentDirectional.topEnd,
        child: HeartButton(onTap: onTap),
      ),
    );
  }
}
