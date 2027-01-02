import 'package:ecommerce/core/resources/assets_manager.dart';
import 'package:ecommerce/core/resources/color_manager.dart';
import 'package:ecommerce/core/resources/styles_manager.dart';
import 'package:ecommerce/core/routes/routes.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen();

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _goNext();
  }

  Future<void> _goNext() async {
    await Future.delayed(const Duration(seconds: 2));
    final nextRoute = await Routes.getInitialRoute();
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(nextRoute);
  }

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return Scaffold(
      backgroundColor: ColorManager.isDark
          ? ColorManager.darkBackground
          : ColorManager.offWhite,
      body: Center(
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 1200),
          curve: Curves.easeOutBack,
          builder: (context, value, child) => Opacity(
            opacity: value.clamp(0.0, 1.0),
            child: Transform.scale(scale: 0.8 + (0.2 * value), child: child),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                SvgAssets.shoporaLogo,
                height: 62.h,
                colorFilter: ColorFilter.mode(
                  ColorManager.brandAccent,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(height: 14.h),
              Text(
                'PURE BEAUTY & NATURALLY',
                style: getMediumStyle(
                  color: ColorManager.isDark
                      ? ColorManager.goldAccent
                      : ColorManager.primary,
                  fontSize: 12.sp,
                ).copyWith(letterSpacing: 3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
