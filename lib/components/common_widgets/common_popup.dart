import 'package:flutter/material.dart';
import 'package:voca_voca/components/common_widgets/clickable_button.dart';
import 'package:voca_voca/components/common_widgets/custom_button.dart';
import 'package:voca_voca/components/common_widgets/custom_textfield.dart';
import 'package:voca_voca/core/constants/app_images.dart';
import 'package:voca_voca/core/theme/app_colors.dart';
import 'package:voca_voca/core/theme/app_size.dart';
import 'package:voca_voca/core/theme/app_text_styles.dart';
import 'package:voca_voca/core/utils/image_loader.dart';

class CustomEditPopup extends StatelessWidget {
  final String title;
  final List<EditField> fields;
  final VoidCallback onSave;
  final VoidCallback onClose;
  final bool? isLoading;

  const CustomEditPopup({
    super.key,
    required this.title,
    required this.fields,
    required this.onSave,
    required this.onClose,
    this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Dialog(
      backgroundColor: AppColors.whitebackground,
      insetPadding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16.widthMultiplier : 200.widthMultiplier,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.radiusMultiplier),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 400.widthMultiplier),
        child: Padding(
          padding: EdgeInsets.all(24.widthMultiplier),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Close button aligned to top right
              Align(
                alignment: Alignment.topRight,
                child: ClickableButton(
                  onTap: onClose,
                  child: ImageLoader.assetSvg(AppIcons.close),
                ),
              ),

              8.verticalSpace,

              /// Title
              Center(child: Text(title, style: CustomTextStyle.size20W500())),

              24.verticalSpace,

              /// Fields
              ...fields.map(
                (field) => Padding(
                  padding: EdgeInsets.only(bottom: 16.heightMultiplier),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        field.label,
                        style: CustomTextStyle.size14W400(
                          color: AppColors.grey,
                        ),
                      ),
                      8.verticalSpace,
                      CustomTextField(
                        obscureText: field.isPassword,
                        maxlines: 1,
                        borderRadius: 12.radiusMultiplier,
                        useLabelText: false,
                        borderColor: AppColors.newborder,
                        prefixIconPadding: field.prefixIconPadding,
                        controller: field.controller,
                        hintText: field.hintText,
                        backgroundColor: AppColors.whitebackground,
                        suffixIconConstraints: field.suffixIconConstraints,
                        suffixIcon: field.suffixIcon,
                        errorBackgroundColor: AppColors.whitebackground,
                        errorText: field.errorText,
                        onChanged: field.onChanged,
                      ),
                    ],
                  ),
                ),
              ),

              /// Save button
              CustomButton(
                text: 'Save',
                isLoading: isLoading ?? false,
                onTap: onSave,
                textStyle: CustomTextStyle.size14W500(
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

class EditField {
  final String label;
  final String hintText;
  final bool isPassword;
  final TextEditingController controller;
  final Widget? suffixIcon;
  final BoxConstraints? suffixIconConstraints;
  final EdgeInsetsGeometry? prefixIconPadding;
  final String? errorText;
  final void Function(String)? onChanged;

  EditField({
    required this.label,
    required this.hintText,
    required this.controller,
    this.isPassword = false,
    this.suffixIcon,
    this.suffixIconConstraints,
    this.prefixIconPadding,
    this.errorText,
    this.onChanged,
  });
}
