import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:voca_voca/components/common_widgets/common_container.dart';
import 'package:voca_voca/components/common_widgets/custom_button.dart';
import 'package:voca_voca/core/theme/app_colors.dart';
import 'package:voca_voca/core/theme/app_size.dart';
import 'package:voca_voca/core/theme/app_text_styles.dart';

class CommonConfirmationDialog extends StatelessWidget {
  final BuildContext rootContext;
  final IconData icon;
  final String heading;
  final String subHeading;
  final String actionButtonText;
  final VoidCallback? onActionTap;

  const CommonConfirmationDialog({
    super.key,
    required this.rootContext,
    required this.icon,
    required this.heading,
    required this.subHeading,
    required this.actionButtonText,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.radiusMultiplier),
      ),
      insetPadding: EdgeInsets.symmetric(
        horizontal: 20.widthMultiplier,
        vertical: 28.heightMultiplier,
      ),
      backgroundColor: AppColors.white100,
      child: CommonContainer(
        // borderRadius: 40.radiusMultiplier,
        padding: EdgeInsets.symmetric(
          horizontal: 12.widthMultiplier,
          vertical: 20.heightMultiplier,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon(icon, size: 44.heightMultiplier, color: AppColors.primary3),
            16.verticalSpace,

            Text(
              subHeading,
              textAlign: TextAlign.center,
              style: CustomTextStyle.size18W500(color: AppColors.black100),
            ),
            24.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomButton(
                  onTap: () {
                    context.pop();
                  },

                  borderGradientColors: AppColors.buttonGradient,
                  textGradientColors: AppColors.buttonGradient,
                  backgroundColor: AppColors.white100,
                  borderColor: AppColors.primary3,
                  width: 140.widthMultiplier,
                  height: 50.heightMultiplier,
                  text: "Cancel",
                  textStyle: CustomTextStyle.size14W500(),
                ),
                16.horizontalSpace,
                CustomButton(
                  onTap: () {
                    Navigator.of(context).pop();
                    onActionTap?.call();
                  },
                  width: 140.widthMultiplier,
                  height: 50.heightMultiplier,
                  text: actionButtonText,
                  textStyle: CustomTextStyle.size14W500(
                    color: AppColors.white100,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
