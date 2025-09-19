import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:voca_voca/components/common_widgets/clickable_button.dart';
import 'package:voca_voca/components/common_widgets/custom_button.dart';
import 'package:voca_voca/components/common_widgets/custom_textfield.dart';
import 'package:voca_voca/core/constants/app_images.dart';
import 'package:voca_voca/core/navigator/app_pages.dart';
import 'package:voca_voca/core/theme/app_colors.dart';
import 'package:voca_voca/core/theme/app_size.dart';
import 'package:voca_voca/core/theme/app_text_styles.dart';
import 'package:voca_voca/core/utils/common_enums.dart';
import 'package:voca_voca/pages/onboarding/cubit/auth_cubit.dart';
import 'package:voca_voca/pages/onboarding/cubit/auth_state.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final TextEditingController fullnameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmpasswordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final authCubit = context.read<AuthCubit>();

    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        return SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Logo
              ClickableButton(
                onTap: () => context.push(Routes.loginScreen),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        AppIcons.appLogotrans,
                        height: 36.heightMultiplier,
                      ),
                      5.horizontalSpace,
                      Text(
                        "",
                        style:
                            isMobile
                                ? CustomTextStyle.size22W500(
                                  color: AppColors.black100,
                                )
                                : CustomTextStyle.size28W500(
                                  color: AppColors.black100,
                                ),
                      ),
                      20.horizontalSpace,
                    ],
                  ),
                ),
              ),
              isMobile ? 15.verticalSpace : 25.verticalSpace,

              /// Title
              Container(
                padding: EdgeInsets.symmetric(
                  vertical: 20.heightMultiplier,
                  horizontal: isMobile ? 8.widthMultiplier : 50.widthMultiplier,
                ),

                decoration: BoxDecoration(
                  color:
                      isMobile
                          ? AppColors.whitebackground
                          : AppColors.containerBg,
                  borderRadius: BorderRadius.circular(24.radiusMultiplier),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Align(
                            alignment:
                                isMobile
                                    ? Alignment.center
                                    : Alignment.centerLeft,
                            child: Column(
                              crossAxisAlignment:
                                  isMobile
                                      ? CrossAxisAlignment.center
                                      : CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Sign Up To Your Account',
                                  style: CustomTextStyle.size20W600(
                                    color: AppColors.black100,
                                  ),
                                ),
                                8.verticalSpace,
                                Text(
                                  'Enter your email and password to sign up',
                                  style: CustomTextStyle.size14W400(
                                    color: AppColors.greyShade,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    32.verticalSpace,

                    /// Full Name
                    Text(
                      'Full Name',
                      style: CustomTextStyle.size14W400(
                        color: AppColors.greyShade,
                      ),
                    ),
                    4.verticalSpace,
                    CustomTextField(
                      onChanged: authCubit.updateFullName,
                      onFieldSubmitted: (p0) {
                        authCubit.signUp();
                        FocusScope.of(context).unfocus();
                        HitTestBehavior.translucent;
                      },
                      borderRadius: 12.radiusMultiplier,
                      useLabelText: false,
                      borderColor:
                          isMobile
                              ? AppColors.newborder
                              : AppColors.transperent,
                      controller: fullnameController,
                      hintText: 'Enter Name',
                      backgroundColor:
                          isMobile
                              ? AppColors.whitebackground
                              : AppColors.white100,
                      errorText:
                          state.fullNameError.isNotEmpty
                              ? state.fullNameError
                              : null,

                      suffixIcon: SvgPicture.asset(AppIcons.profile),
                    ),

                    16.verticalSpace,

                    /// Email
                    Text(
                      'Enter email',
                      style: CustomTextStyle.size14W400(
                        color: AppColors.greyShade,
                      ),
                    ),
                    4.verticalSpace,
                    CustomTextField(
                      onChanged: authCubit.updateEmail,
                      onFieldSubmitted: (p0) {
                        authCubit.signUp();
                        FocusScope.of(context).unfocus();
                        HitTestBehavior.translucent;
                      },
                      borderRadius: 12.radiusMultiplier,
                      useLabelText: false,
                      borderColor:
                          isMobile
                              ? AppColors.newborder
                              : AppColors.transperent,
                      controller: emailController,
                      hintText: 'Enter Email',
                      backgroundColor:
                          isMobile
                              ? AppColors.whitebackground
                              : AppColors.white100,
                      errorText:
                          state.signupEmailError.isNotEmpty
                              ? state.signupEmailError
                              : null,

                      suffixIcon: Icon(Icons.email, color: AppColors.icon),
                    ),
                    16.verticalSpace,

                    /// Password
                    Text(
                      'Enter Password',
                      style: CustomTextStyle.size14W400(
                        color: AppColors.greyShade,
                      ),
                    ),
                    4.verticalSpace,
                    CustomTextField(
                      obscureText: !state.showSignUpPassword,
                      onFieldSubmitted: (p0) {
                        authCubit.signUp();
                        FocusScope.of(context).unfocus();
                        HitTestBehavior.translucent;
                      },
                      onChanged: authCubit.updatePassword,
                      borderRadius: 12.radiusMultiplier,
                      maxlines: 1,
                      useLabelText: false,
                      borderColor:
                          isMobile
                              ? AppColors.newborder
                              : AppColors.transperent,
                      controller: passwordController,
                      hintText: 'Enter Password',
                      backgroundColor:
                          isMobile
                              ? AppColors.whitebackground
                              : AppColors.white100,
                      errorText:
                          state.signupPasswordError.isNotEmpty
                              ? state.signupPasswordError
                              : null,
                      suffixIcon: ClickableButton(
                        onTap: () {
                          authCubit.toggleLoginPasswordIcon(
                            toggle: ShowPassword.signUp,
                          );
                        },
                        child: Icon(
                          state.showSignUpPassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: AppColors.icon,
                        ),
                      ),
                    ),

                    16.verticalSpace,

                    /// Confirm Password
                    Text(
                      'Confirm Password',
                      style: CustomTextStyle.size14W400(
                        color: AppColors.greyShade,
                      ),
                    ),
                    4.verticalSpace,
                    CustomTextField(
                      obscureText: !state.showConfSignUpPassword,
                      onFieldSubmitted: (p0) {
                        authCubit.signUp();
                        FocusScope.of(context).unfocus();
                        HitTestBehavior.translucent;
                      },
                      onChanged: authCubit.updateConfirmPassword,
                      maxlines: 1,
                      borderRadius: 12.radiusMultiplier,
                      useLabelText: false,
                      borderColor:
                          isMobile
                              ? AppColors.newborder
                              : AppColors.transperent,
                      controller: confirmpasswordController,
                      hintText: 'Confirm Password',
                      backgroundColor:
                          isMobile
                              ? AppColors.whitebackground
                              : AppColors.white100,
                      errorText:
                          state.confirmPasswordError.isNotEmpty
                              ? state.confirmPasswordError
                              : null,
                      suffixIcon: ClickableButton(
                        onTap: () {
                          authCubit.toggleLoginPasswordIcon(
                            toggle: ShowPassword.confiSignUp,
                          );
                        },
                        child: Icon(
                          state.showConfSignUpPassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: AppColors.icon,
                        ),
                      ),
                    ),

                    8.verticalSpace,

                    Text(
                      'Use at least 8 characters with one uppercase letter',
                      style: CustomTextStyle.size10W400(
                        color: AppColors.greyShade,
                      ),
                    ),
                    16.verticalSpace,

                    /// Sign Up Button
                    CustomButton(
                      text: 'Sign Up',
                      isLoading: state.isLoading,
                      textStyle: CustomTextStyle.size14W500(
                        color: AppColors.white100,
                      ),
                      onTap: () {
                        authCubit.signUp();
                        FocusScope.of(context).unfocus();
                        HitTestBehavior.translucent;
                      },
                    ),

                    24.verticalSpace,

                    /// Login Link
                    Center(
                      child: RichText(
                        text: TextSpan(
                          text: 'Already have an account? ',
                          style: CustomTextStyle.size14W400(
                            color: AppColors.greyShade,
                          ),
                          children: [
                            TextSpan(
                              text: 'Log In',
                              style: CustomTextStyle.size14W500(
                                color: AppColors.primary3,
                              ),
                              recognizer:
                                  TapGestureRecognizer()
                                    ..onTap = () {
                                      context.go(Routes.loginScreen);
                                    },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
