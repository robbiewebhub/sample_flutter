import 'package:flutter/material.dart';
import 'package:voca_voca/core/theme/app_colors.dart';

class CommonFunctions {
  static Widget progressIndicator({double? size}) {
    return Center(
      child: SizedBox(
        width: size ?? 34,
        height: size ?? 34,
        child: CircularProgressIndicator(
          color: AppColors.primary3,
          strokeWidth: 2,
        ),
      ),
    );
  }
}
