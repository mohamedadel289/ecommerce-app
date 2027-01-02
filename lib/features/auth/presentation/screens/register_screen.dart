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
import 'package:ecommerce/features/auth/domain/entities/register_data.dart';
import 'package:ecommerce/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:ecommerce/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen();

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    final isDark = ColorManager.isDark;
    final labelStyle = getMediumStyle(
      color: ColorManager.text,
    ).copyWith(fontSize: FontSize.s18);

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
                  CustomTextField(
                    backgroundColor: ColorManager.cardBg,
                    borderBackgroundColor: ColorManager.softBorder,
                    cursorColor: ColorManager.brandAccent,
                    labelTextStyle: labelStyle,
                    hint: 'enter your full name',
                    label: 'Full Name',
                    textInputType: TextInputType.name,
                    validation: Validator.validateFullName,
                    controller: _nameController,
                  ),
                  SizedBox(height: Sizes.s18.h),
                  CustomTextField(
                    hint: 'enter your mobile no.',
                    backgroundColor: ColorManager.cardBg,
                    borderBackgroundColor: ColorManager.softBorder,
                    cursorColor: ColorManager.brandAccent,
                    labelTextStyle: labelStyle,
                    label: 'Mobile Number',
                    validation: Validator.validatePhoneNumber,
                    textInputType: TextInputType.phone,
                    controller: _phoneController,
                  ),
                  SizedBox(height: Sizes.s18.h),
                  CustomTextField(
                    hint: 'enter your email address',
                    backgroundColor: ColorManager.cardBg,
                    borderBackgroundColor: ColorManager.softBorder,
                    cursorColor: ColorManager.brandAccent,
                    labelTextStyle: labelStyle,
                    label: 'E-mail address',
                    validation: Validator.validateEmail,
                    textInputType: TextInputType.emailAddress,
                    controller: _emailController,
                  ),
                  SizedBox(height: Sizes.s18.h),
                  CustomTextField(
                    hint: 'enter your password',
                    backgroundColor: ColorManager.cardBg,
                    borderBackgroundColor: ColorManager.softBorder,
                    cursorColor: ColorManager.brandAccent,
                    labelTextStyle: labelStyle,
                    label: 'Password',
                    validation: Validator.validatePassword,
                    isObscured: true,
                    textInputType: TextInputType.text,
                    controller: _passwordController,
                  ),
                  SizedBox(height: Sizes.s50.h),
                  Center(
                    child: SizedBox(
                      height: Sizes.s60.h,
                      width: MediaQuery.sizeOf(context).width * .9,
                      child: BlocListener<AuthCubit, AuthState>(
                        listener: (context, state) {
                          if (state is RegisterLoading) {
                            UIUtils.showLoading(context);
                          } else if (state is RegisterFailure) {
                            UIUtils.hideLoading(context);
                            UIUtils.showMessage(state.error);
                          } else if (state is RegisterSuccess) {
                            UIUtils.hideLoading(context);
                            Navigator.of(
                              context,
                            ).pushReplacementNamed(Routes.home);
                          }
                        },
                        child: CustomElevatedButton(
                          label: 'Register',
                          backgroundColor: isDark
                              ? ColorManager.white
                              : ColorManager.primary,
                          isStadiumBorder: false,
                          textStyle: getBoldStyle(
                            color: isDark
                                ? ColorManager.primary
                                : ColorManager.white,
                            fontSize: FontSize.s20,
                          ),
                          onTap: () {
                            if (_formKey.currentState!.validate()) {
                              context.read<AuthCubit>().register(
                                RegisterData(
                                  name: _nameController.text.trim(),
                                  email: _emailController.text.trim(),
                                  password: _passwordController.text,
                                  phone: _phoneController.text.trim(),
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
                        'Already have an account?',
                        style: getSemiBoldStyle(
                          color: ColorManager.text.withValues(alpha: 0.75),
                        ).copyWith(fontSize: FontSize.s16),
                      ),
                      SizedBox(width: Sizes.s8.w),
                      GestureDetector(
                        onTap: () => Navigator.of(
                          context,
                        ).pushReplacementNamed(Routes.login),
                        child: Text(
                          'Login',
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
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
