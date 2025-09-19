import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:voca_voca/components/common_widgets/clickable_button.dart';
import 'package:voca_voca/components/common_widgets/common_background.dart';
import 'package:voca_voca/components/common_widgets/custom_button.dart';
import 'package:voca_voca/components/common_widgets/custom_textfield.dart';
import 'package:voca_voca/core/constants/app_images.dart';
import 'package:voca_voca/core/navigator/app_pages.dart';
import 'package:voca_voca/core/theme/app_colors.dart';
import 'package:voca_voca/core/theme/app_size.dart';
import 'package:voca_voca/core/theme/app_text_styles.dart';
import 'package:voca_voca/pages/onboarding/cubit/auth_cubit.dart';
import 'package:voca_voca/pages/onboarding/cubit/auth_state.dart';

class ForgetPasswordPage extends StatefulWidget {
  const ForgetPasswordPage({super.key});

  @override
  State<ForgetPasswordPage> createState() => _ForgetPasswordPageState();
}

class _ForgetPasswordPageState extends State<ForgetPasswordPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool rememberMe = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return CommonBackground(
      appBar: AppBar(
        backgroundColor: AppColors.transperent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.black100, size: 24),
          onPressed: () {
            context.pop();
          },
          splashRadius: 24,
        ),
      ),

      backgroundColor: Colors.white,
      child: isMobile ? _buildMobileLayout() : _buildWebLayout(),
    );
  }

  Widget _buildWebLayout() {
    return SizedBox.expand(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Center(
              child: Container(
                width: 500.widthMultiplier,
                padding: EdgeInsets.all(24.widthMultiplier),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.radiusMultiplier),
                ),
                child: _buildForgetPasswordForm(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileLayout() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        vertical: 12.heightMultiplier,
        horizontal: 24.widthMultiplier,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 400.widthMultiplier),
            child: Container(child: _buildForgetPasswordForm()),
          ),
        ],
      ),
    );
  }

  Widget _buildForgetPasswordForm() {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final cubit = context.read<AuthCubit>();
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClickableButton(
                onTap: () {
                  context.push(Routes.loginScreen);
                },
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
                horizontal: isMobile ? 8.widthMultiplier : 24.widthMultiplier,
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
                      children: [
                        Text(
                          'Password Recovery',
                          style: CustomTextStyle.size20W600(
                            color: AppColors.black100,
                          ),
                        ),
                        8.verticalSpace,
                        Text(
                          'Enter your email address associated with your account. We Will Send you a link to reset your password.',
                          textAlign: TextAlign.center,
                          style: CustomTextStyle.size14W400(
                            color: AppColors.greyShade,
                          ),
                        ),
                      ],
                    ),
                  ),
                  24.verticalSpace,
                  Text(
                    'Enter email',
                    style: CustomTextStyle.size14W400(
                      color: AppColors.greyShade,
                    ),
                  ),
                  4.verticalSpace,
                  CustomTextField(
                    onChanged: cubit.updateForgetEmail,
                    borderRadius: 12.radiusMultiplier,
                    useLabelText: false,
                    borderColor:
                        isMobile ? AppColors.newborder : AppColors.transperent,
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

                  24.verticalSpace,

                  CustomButton(
                    text: 'Send Reset Link',
                    textStyle: CustomTextStyle.size14W500(
                      color: AppColors.white100,
                    ),
                    onTap: () {
                      cubit.sendResetLink();
                    },
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
