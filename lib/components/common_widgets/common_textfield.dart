
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:voca_voca/core/theme/app_colors.dart';
import 'package:voca_voca/core/theme/app_text_styles.dart';

class CommonTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final AutovalidateMode? autovalidateMode;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final List<TextInputFormatter>? inputFormatters;
  final TextStyle? hintTextStyle;
  final double? borderRadius;
  final Color? borderColor;
  final bool? readOnly;
  final double? height;
  final Color? backgroundColor;
  final void Function()? onTap;
  final TextStyle? textStyle;
  final bool? useLabelText;
  final int? maxlines;
  final int? maxLength;
  final String? errorText;

  const CommonTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.autovalidateMode,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.onChanged,
    this.inputFormatters,
    this.hintTextStyle,
    this.borderRadius,
    this.borderColor,
    this.readOnly,
    this.height,
    this.backgroundColor,
    this.onTap,
    this.textStyle,
    this.useLabelText = true,
    this.maxlines,
    this.maxLength,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius ?? 8.r),
      ),
      child: Center(
        child: TextFormField(
          maxLength: maxLength,
          maxLines: obscureText ? 1 : maxlines,

          readOnly: readOnly ?? false,
          autovalidateMode: autovalidateMode,
          inputFormatters: inputFormatters,
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          validator: validator,
          onChanged: onChanged,
          onTap: onTap,

          style:
              textStyle ??
              CustomTextStyle.size14W500(color: AppColors.black100),
          decoration: InputDecoration(
            filled: true,
            fillColor: backgroundColor ?? Colors.transparent,
            prefixIcon: prefixIcon,
            suffixIcon:
                suffixIcon != null
                    ? IconTheme(
                      data: IconThemeData(color: AppColors.grey),
                      child: suffixIcon!,
                    )
                    : null,

            labelText: useLabelText == true ? hintText : null,
            hintText: useLabelText == true ? null : hintText,
            labelStyle:
                hintTextStyle ??
                CustomTextStyle.size16W400(color: AppColors.grey),
            hintStyle:
                hintTextStyle ??
                CustomTextStyle.size16W400(color: AppColors.grey),
            errorText: errorText,
            border: border(),
            focusedBorder: border(),
            enabledBorder: border(),
            disabledBorder: border(),
            contentPadding: EdgeInsets.symmetric(
              vertical: 16.h,
              horizontal: 12.w,
            ),
          ),
        ),
      ),
    );
  }

  OutlineInputBorder border() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(borderRadius ?? 16.r),
      borderSide: BorderSide(color: borderColor ?? AppColors.border, width: 2),
    );
  }
}
