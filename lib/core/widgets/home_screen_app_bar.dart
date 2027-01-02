import 'package:ecommerce/core/resources/assets_manager.dart';
import 'package:ecommerce/core/resources/color_manager.dart';
import 'package:ecommerce/core/resources/font_manager.dart';
import 'package:ecommerce/core/resources/styles_manager.dart';
import 'package:ecommerce/core/resources/values_manager.dart';
import 'package:ecommerce/core/routes/routes.dart';
import 'package:ecommerce/core/theme/theme_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreenAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool? automaticallyImplyLeading;
  const HomeScreenAppBar({this.automaticallyImplyLeading});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final fgColor = ColorManager.brandAccent;

    OutlineInputBorder buildBorder(Color color) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(10000),
      borderSide: BorderSide(width: Sizes.s1, color: color),
    );

    return AppBar(
      iconTheme: IconThemeData(color: fgColor),
      centerTitle: false,
      automaticallyImplyLeading: automaticallyImplyLeading ?? false,
      title: SvgPicture.asset(
        SvgAssets.shoporaLogo,
        height: 28.h,
        colorFilter: ColorFilter.mode(fgColor, BlendMode.srcIn),
      ),
      actions: [
        IconButton(
          onPressed: () => context.read<ThemeCubit>().toggleTheme(),
          icon: Icon(
            ColorManager.isDark
                ? Icons.light_mode_rounded
                : Icons.dark_mode_rounded,
            color: fgColor,
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: Size(Sizes.s100.w, Sizes.s60.h),
        child: Padding(
          padding: EdgeInsets.all(Insets.s8.sp),
          child: Row(
            children: [
              Expanded(
                child: TextFormField(
                  cursorColor: fgColor,
                  style: getRegularStyle(
                    color: fgColor,
                    fontSize: FontSize.s16,
                  ),
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: Insets.s12.w,
                      vertical: Insets.s8.h,
                    ),
                    enabledBorder: buildBorder(fgColor),
                    focusedBorder: buildBorder(fgColor),
                    disabledBorder: buildBorder(fgColor),
                    focusedErrorBorder: buildBorder(fgColor),
                    errorBorder: buildBorder(ColorManager.error),
                    prefixIcon: ImageIcon(
                      const AssetImage(IconsAssets.search),
                      color: fgColor,
                    ),
                    hintText: 'what do you search for?',
                    hintStyle: getRegularStyle(
                      color: fgColor.withValues(alpha: 0.7),
                      fontSize: FontSize.s16,
                    ),
                  ),
                ),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).pushNamed(Routes.cart),
                icon: ImageIcon(
                  const AssetImage(IconsAssets.cart),
                  color: fgColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size(0, 130.h);
}
