import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../components/common_widgets/clickable_button.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'global_keys.dart';

void customToast({
  required String? message,
  bool? isSuccess = false,
  int? mobileToastDuration,
  Duration duration = const Duration(seconds: 4),
}) {
  if (kIsWeb == false) {
    Fluttertoast.showToast(
      webPosition: 'right',
      msg: message ?? "Something went wrong",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.TOP_RIGHT,
      timeInSecForIosWeb: mobileToastDuration ?? 4,
      backgroundColor: AppColors.black100,
      textColor: AppColors.white100,
      fontSize: 14.sp,
    );
  } else {
    OverlayEntry? overlayEntry;
    bool isClosed = false;

    void close() {
      if (!isClosed) {
        overlayEntry?.remove();
        isClosed = true;
      }
    }

    overlayEntry = OverlayEntry(
      builder: (BuildContext context) {
        final Size size = MediaQuery.of(context).size;
        return Positioned(
          top: 16.0,
          right: 16.0,
          child: Material(
            color: Colors.transparent,
            child: Container(
              decoration: BoxDecoration(
                color: isSuccess == true ? AppColors.green : AppColors.red,
                borderRadius: BorderRadius.circular(10.r),
                boxShadow: [
                  BoxShadow(
                    color: Color(0XFF141414).withValues(alpha: .12),
                    blurRadius: 18,
                    offset: const Offset(0, 0),
                    blurStyle: BlurStyle.outer,
                  ),
                ],
              ),
              padding: EdgeInsets.only(left: 3.w),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 12.0,
                ),
                decoration: BoxDecoration(
                  color: AppColors.whitebackground,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: SizedBox(
                  width: size.width < 500.w ? 150.w : 350.w,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            isSuccess == true ? 'Success' : 'Error',
                            style: CustomTextStyle.size16W600(
                              color:
                                  isSuccess == true
                                      ? AppColors.green
                                      : AppColors.red,
                            ),
                          ),
                          const Spacer(),
                          ClickableButton(
                            onTap: close,
                            child: CircleAvatar(
                              radius: 8.r,
                              backgroundColor:
                                  isSuccess == true
                                      ? AppColors.green
                                      : AppColors.red,
                              child: Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 12.sp,
                              ),
                            ),
                          ),
                        ],
                      ),
                      8.horizontalSpace,
                      Text(
                        message ?? "Something went wrong",
                        style: CustomTextStyle.size12W400(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );

    final overlayState = GlobalKeys.navigatorKey.currentState?.overlay;
    overlayState?.insert(overlayEntry);

    Future.delayed(duration, close);
  }
}
