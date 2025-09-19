import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:voca_voca/core/navigator/app_pages.dart';
import 'package:voca_voca/core/preference/preference_helper.dart';
import 'package:voca_voca/core/theme/app_colors.dart';
import 'package:voca_voca/core/theme/app_text_styles.dart';
import 'package:voca_voca/core/theme/app_size.dart';
import 'package:voca_voca/components/common_widgets/custom_button.dart';

class ErrorPage extends StatelessWidget {
  const ErrorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whitebackground,
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20.widthMultiplier),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Error Message
              Text(
                "An error occurred,\nplease login again",
                textAlign: TextAlign.center,
                style: CustomTextStyle.size20W600(color: AppColors.red),
              ),
              20.verticalSpace,

              // Custom Button
              CustomButton(
                text: "Login Again",
                onTap: () async {
                  await PreferenceHelper.clearAllPreferences();
                  Pages.appRouter.goNamed(Routes.loginScreen);
                },
                width: 180.widthMultiplier,
                height: 46.heightMultiplier,
                radius: 12.radiusMultiplier,
                textStyle: CustomTextStyle.size16W600(
                  color: AppColors.white100,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
