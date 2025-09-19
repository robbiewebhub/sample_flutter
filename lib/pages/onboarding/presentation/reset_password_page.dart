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
import 'package:voca_voca/core/utils/common_enums.dart';
import 'package:voca_voca/pages/onboarding/cubit/auth_cubit.dart';
import 'package:voca_voca/pages/onboarding/cubit/auth_state.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key, this.token});
  final String? token;

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final TextEditingController resetPasswordController = TextEditingController();
  final TextEditingController confirmResetPasswordController =
      TextEditingController();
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
          /// Left: Login Card
          Expanded(
            child: Center(
              child: Container(
                width: 500.widthMultiplier,
                padding: EdgeInsets.all(24.widthMultiplier),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.radiusMultiplier),
                ),
                child: _buildResetPasswordForm(),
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
            child: Container(
             
              child: _buildResetPasswordForm(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResetPasswordForm() {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final cubit = context.read<AuthCubit>();
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        return Column(
          mainAxisSize: MainAxisSize.min, 
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            /// Logo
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
                          'Reset Password',
                          style: CustomTextStyle.size20W600(
                            color: AppColors.black100,
                          ),
                        ),
                        8.verticalSpace,
                        Text(
                          'Enter New Password.',
                          textAlign: TextAlign.center,
                          style: CustomTextStyle.size14W400(
                            color: AppColors.greyShade,
                          ),
                        ),
                      ],
                    ),
                  ),
                  24.verticalSpace,

                  CustomTextField(
                    onChanged: cubit.updateNewPassword,
                    obscureText: !state.showResetPassword,
                    borderRadius: 12.radiusMultiplier,
                    maxlines: 1,
                    useLabelText: false,
                    borderColor:
                        isMobile ? AppColors.newborder : AppColors.transperent,
                    controller: resetPasswordController,
                    hintText: 'New Password',
                    backgroundColor:
                        isMobile
                            ? AppColors.whitebackground
                            : AppColors.white100,
                    errorText:
                        state.newPasswordError.isNotEmpty
                            ? state.newPasswordError
                            : null,

                    suffixIcon: ClickableButton(
                      onTap: () {
                        cubit.toggleLoginPasswordIcon(
                          toggle: ShowPassword.restPassword,
                        );
                      },
                      child: Icon(
                        state.showResetPassword
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: AppColors.icon,
                      ),
                    ),
                  ),
                  4.verticalSpace,
                  CustomTextField(
                    onChanged: cubit.updateConfirmResetPassword,
                    obscureText: !state.showConfirmResetPassword,
                    borderRadius: 12.radiusMultiplier,
                    maxlines: 1,
                    useLabelText: false,
                    borderColor:
                        isMobile ? AppColors.newborder : AppColors.transperent,
                    controller: confirmResetPasswordController,
                    hintText: 'Confirm Password',
                    backgroundColor:
                        isMobile
                            ? AppColors.whitebackground
                            : AppColors.white100,
                    errorText:
                        state.loginEmailError.isNotEmpty
                            ? state.loginEmailError
                            : null,

                    suffixIcon: ClickableButton(
                      onTap: () {
                        cubit.toggleLoginPasswordIcon(
                          toggle: ShowPassword.confirmResetPassword,
                        );
                      },
                      child: Icon(
                        state.showConfirmResetPassword
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: AppColors.icon,
                      ),
                    ),
                  ),
                  24.verticalSpace,

                  /// Log In Button
                  CustomButton(
                    text: 'Reset Password',
                    textStyle: CustomTextStyle.size14W500(
                      color: AppColors.white100,
                    ),
                    isLoading:
                        state.resetPasswordApiStatus == ApiStatus.loading,
                    onTap: () {
                      cubit.resetPassword(
                        newPassword: state.newPassword,
                        userId: widget.token ?? '',
                      );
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
