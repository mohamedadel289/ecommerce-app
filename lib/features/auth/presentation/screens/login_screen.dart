import 'package:ecommerce/core/resources/assets_manager.dart';
import 'package:ecommerce/core/resources/color_manager.dart';
import 'package:ecommerce/core/resources/font_manager.dart';
import 'package:ecommerce/core/resources/styles_manager.dart';
import 'package:ecommerce/core/resources/values_manager.dart';
import 'package:ecommerce/core/routes/routes.dart';
import 'package:ecommerce/core/utils/ui_utils.dart';
import 'package:ecommerce/core/utils/validator.dart';
import 'package:ecommerce/core/widgets/custom_elevated_button.dart';
import 'package:ecommerce/core/widgets/custom_text_field.dart';
import 'package:ecommerce/features/auth/domain/entities/login_data.dart';
import 'package:ecommerce/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:ecommerce/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen();

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final isDark = ColorManager.isDark;
    return Scaffold(
      backgroundColor: ColorManager.scaffoldBg,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(Insets.s20.sp),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: Sizes.s40.h),
                  Center(
                    child: SvgPicture.asset(
                      SvgAssets.shoporaLogo,
                      height: 64.h,
                      colorFilter: ColorFilter.mode(
                        ColorManager.brandAccent,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  SizedBox(height: Sizes.s40.h),
                  Text(
                    'Welcome Back To Avena',
                    style: getBoldStyle(
                      color: ColorManager.brandAccent,
                    ).copyWith(fontSize: FontSize.s24),
                  ),
                  Text(
                    'Please sign in with your mail',
                    style: getLightStyle(
                      color: ColorManager.text.withValues(alpha: 0.7),
                    ).copyWith(fontSize: FontSize.s16),
                  ),
                  SizedBox(height: Sizes.s50.h),
                  CustomTextField(
                    backgroundColor: ColorManager.cardBg,
                    borderBackgroundColor: ColorManager.softBorder,
                    cursorColor: ColorManager.brandAccent,
                    labelTextStyle: getMediumStyle(
                      color: ColorManager.text,
                    ).copyWith(fontSize: FontSize.s18),
                    hint: 'enter your email',
                    label: 'Email',
                    textInputType: TextInputType.emailAddress,
                    validation: Validator.validateEmail,
                    controller: _emailController,
                  ),
                  SizedBox(height: Sizes.s28.h),
                  CustomTextField(
                    hint: 'enter your password',
                    backgroundColor: ColorManager.cardBg,
                    borderBackgroundColor: ColorManager.softBorder,
                    cursorColor: ColorManager.brandAccent,
                    labelTextStyle: getMediumStyle(
                      color: ColorManager.text,
                    ).copyWith(fontSize: FontSize.s18),
                    label: 'Password',
                    validation: Validator.validatePassword,
                    isObscured: true,
                    textInputType: TextInputType.text,
                    controller: _passwordController,
                  ),
                  SizedBox(height: Sizes.s8.h),
                  Row(
                    children: [
                      const Spacer(),
                      GestureDetector(
                        onTap: () {},
                        child: Text(
                          'Forget password?',
                          style: getMediumStyle(
                            color: ColorManager.brandAccent,
                          ).copyWith(fontSize: FontSize.s18),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: Sizes.s60.h),
                  Center(
                    child: SizedBox(
                      child: BlocListener<AuthCubit, AuthState>(
                        listener: (context, state) {
                          if (state is LoginLoading) {
                            UIUtils.showLoading(context);
                          } else if (state is LoginFailure) {
                            UIUtils.hideLoading(context);
                            UIUtils.showMessage(state.error);
                          } else if (state is LoginSuccess) {
                            UIUtils.hideLoading(context);
                            Navigator.of(
                              context,
                            ).pushReplacementNamed(Routes.home);
                          }
                        },
                        child: CustomElevatedButton(
                          label: 'Login',
                          backgroundColor: isDark
                              ? ColorManager.white
                              : ColorManager.primary,
                          isStadiumBorder: false,
                          textStyle: getBoldStyle(
                            color: isDark
                                ? ColorManager.primary
                                : ColorManager.white,
                            fontSize: FontSize.s18,
                          ),
                          onTap: () {
                            if (_formKey.currentState!.validate()) {
                              context.read<AuthCubit>().login(
                                LoginData(
                                  email: _emailController.text.trim(),
                                  password: _passwordController.text,
                                ),
                              );
                            }
                          },
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 30.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Don’t have an account?',
                        style: getSemiBoldStyle(
                          color: ColorManager.text.withValues(alpha: 0.75),
                        ).copyWith(fontSize: FontSize.s16),
                      ),
                      SizedBox(width: Sizes.s8.w),
                      GestureDetector(
                        onTap: () => Navigator.of(
                          context,
                        ).pushReplacementNamed(Routes.register),
                        child: Text(
                          'Create Account',
                          style: getSemiBoldStyle(
                            color: ColorManager.brandAccent,
                          ).copyWith(fontSize: FontSize.s16),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
