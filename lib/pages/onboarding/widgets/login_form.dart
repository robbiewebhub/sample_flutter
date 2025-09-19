import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:voca_voca/components/common/common_functions.dart';
import 'package:voca_voca/components/common_widgets/clickable_button.dart';
import 'package:voca_voca/components/common_widgets/custom_button.dart';
import 'package:voca_voca/components/common_widgets/custom_textfield.dart';
import 'package:voca_voca/core/constants/app_images.dart';
import 'package:voca_voca/core/navigator/app_pages.dart';
import 'package:voca_voca/core/theme/app_colors.dart';
import 'package:voca_voca/core/theme/app_size.dart';
import 'package:voca_voca/core/theme/app_text_styles.dart';
import 'package:voca_voca/core/utils/common_enums.dart';
import 'package:voca_voca/core/utils/image_loader.dart';
import 'package:voca_voca/pages/onboarding/cubit/auth_cubit.dart';
import 'package:voca_voca/pages/onboarding/cubit/auth_state.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool rememberMe = false;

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
              Center(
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
              isMobile ? 15.verticalSpace : 25.verticalSpace,

              /// Title
              Container(
                padding: EdgeInsets.symmetric(
                  vertical: 20.heightMultiplier,
                  horizontal: isMobile ? 8.widthMultiplier : 60.widthMultiplier,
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
                    Align(
                      alignment:
                          isMobile ? Alignment.center : Alignment.centerLeft,
                      child: Column(
                        crossAxisAlignment:
                            isMobile
                                ? CrossAxisAlignment.center
                                : CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Log In To Your Account',
                            style: CustomTextStyle.size20W600(
                              color: AppColors.black100,
                            ),
                          ),
                          8.verticalSpace,
                          Text(
                            'Enter your email and password to log in',
                            style: CustomTextStyle.size14W400(
                              color: AppColors.greyShade,
                            ),
                          ),
                        ],
                      ),
                    ),
                    32.verticalSpace,

                    /// Email
                    Text(
                      'Enter Email',
                      style: CustomTextStyle.size14W400(
                        color: AppColors.greyShade,
                      ),
                    ),
                    4.verticalSpace,
                    CustomTextField(
                      onChanged: authCubit.updateLoginEmail,
                      onFieldSubmitted: (p0) {
                        final validateLogin = authCubit.validateSignin();
                        if (validateLogin) {
                          authCubit.login(
                            email: state.loginemail,
                            password: state.loginpassword,
                          );
                        }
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
                          state.loginEmailError.isNotEmpty
                              ? state.loginEmailError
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
                      onFieldSubmitted: (p0) {
                        final validateLogin = authCubit.validateSignin();
                        if (validateLogin) {
                          authCubit.login(
                            email: state.loginemail,
                            password: state.loginpassword,
                          );
                        }
                        FocusScope.of(context).unfocus();
                        HitTestBehavior.translucent;
                      },
                      obscureText: !state.showLoginPassword,
                      maxlines: 1,
                      onChanged: authCubit.updateLoginPassword,
                      borderRadius: 12.radiusMultiplier,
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
                          state.loginPasswordError.isNotEmpty
                              ? state.loginPasswordError
                              : null,

                      suffixIcon: ClickableButton(
                        onTap: () {
                          authCubit.toggleLoginPasswordIcon(
                            toggle: ShowPassword.login,
                          );
                        },
                        child: Icon(
                          state.showLoginPassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: AppColors.icon,
                        ),
                      ),
                    ),
                    24.verticalSpace,

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              width: 20.widthMultiplier,
                              height: 20.heightMultiplier,
                              child: Checkbox(
                                value: rememberMe,
                                activeColor: AppColors.primary3,
                                side: BorderSide(color: AppColors.primary3),
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                onChanged: (val) {
                                  setState(() {
                                    rememberMe = val ?? false;
                                  });
                                },
                              ),
                            ),
                            10.horizontalSpace,
                            Text(
                              'Remember Me',
                              style: CustomTextStyle.size14W400(
                                color: AppColors.black100,
                              ),
                            ),
                          ],
                        ),

                        ClickableButton(
                          onTap: () {
                            context.pushNamed(Routes.forgetPasswordScreen);
                          },
                          child: Text(
                            'Forget Password?',
                            style: CustomTextStyle.size14W400(
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    24.verticalSpace,

                    /// Login Btn
                    CustomButton(
                      text: 'Log In',
                      isLoading: state.isLoading,
                      textStyle: CustomTextStyle.size14W500(
                        color: AppColors.white100,
                      ),
                      onTap: () {
                        final validateLogin = authCubit.validateSignin();
                        if (validateLogin) {
                          authCubit.login(
                            email: state.loginemail,
                            password: state.loginpassword,
                          );
                        }
                        FocusScope.of(context).unfocus();
                        HitTestBehavior.translucent;
                      },
                    ),

                    12.verticalSpace,
                    Center(
                      child: Text(
                        'OR',
                        style: CustomTextStyle.size14W500(
                          color: AppColors.primary3,
                        ),
                      ),
                    ),
                    12.verticalSpace,
                    ClickableButton(
                      onTap: () {
                        authCubit.signInWithGoogle();
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ImageLoader.asset(
                            AppImages.googleIcon,
                            height: 24.widthMultiplier,
                            width: 24.widthMultiplier,
                          ),
                          12.horizontalSpace,
                          Text(
                            'Sign in with Google',
                            style: CustomTextStyle.size14W500(
                              color: AppColors.black100,
                            ),
                          ),
                          if (state.googleLoginApiStatus ==
                              ApiStatus.loading) ...[
                            10.horizontalSpace,

                            CommonFunctions.progressIndicator(size: 15),
                          ],
                        ],
                      ),
                    ),
                    if (!kIsWeb && Platform.isIOS) ...[
                      15.verticalSpace,
                      ClickableButton(
                        onTap: () {
                          authCubit.signInWithApple();
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ImageLoader.asset(
                              AppImages.appleIcon,
                              height: 24.widthMultiplier,
                              width: 24.widthMultiplier,
                            ),
                            12.horizontalSpace,
                            Text(
                              'Sign in with Apple',
                              style: CustomTextStyle.size14W500(
                                color: AppColors.black100,
                              ),
                            ),

                            if (state.appleLoginApiStatus ==
                                ApiStatus.loading) ...[
                              10.horizontalSpace,

                              CommonFunctions.progressIndicator(size: 15),
                            ],
                          ],
                        ),
                      ),
                    ],

                    /// Create Account
                    24.verticalSpace,
                    Center(
                      child: RichText(
                        text: TextSpan(
                          text: 'Not Registered Yet? ',
                          style: CustomTextStyle.size14W400(
                            color: AppColors.greyShade,
                          ),
                          children: [
                            TextSpan(
                              text: 'Create An Account',
                              style: CustomTextStyle.size14W500(
                                color: AppColors.primary3,
                              ),
                              recognizer:
                                  TapGestureRecognizer()
                                    ..onTap = () {
                                      context.pushNamed(Routes.signupScreen);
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
