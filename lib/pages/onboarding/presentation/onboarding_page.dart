import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:voca_voca/components/common_widgets/common_background.dart';
import 'package:voca_voca/components/common_widgets/dismiss_keyboard.dart';
import 'package:voca_voca/core/constants/app_images.dart';
import 'package:voca_voca/core/theme/app_colors.dart';
import 'package:voca_voca/core/theme/app_size.dart';
import 'package:voca_voca/core/theme/app_text_styles.dart';
import 'package:voca_voca/pages/onboarding/widgets/login_form.dart';

class VocaVocaLoginPage extends StatefulWidget {
  const VocaVocaLoginPage({super.key});

  @override
  State<VocaVocaLoginPage> createState() => _VocaVocaLoginPageState();
}

class _VocaVocaLoginPageState extends State<VocaVocaLoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool rememberMe = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return DismissKeyboard(
      child: CommonBackground(
        backgroundColor: Colors.white,
        child: isMobile ? _buildMobileLayout() : _buildWebLayout(),
      ),
    );
  }

  Widget _buildWebLayout() {
    return SizedBox.expand(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// Left: Login Card
          Expanded(
            flex: 2,
            child: Center(
              child: Container(
                width: 500.widthMultiplier,
                padding: EdgeInsets.symmetric(vertical: 24.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: LoginForm(),
              ),
            ),
          ),

          /// Right: Welcome Banner
          Expanded(
            flex: 2,
            child: Container(
              margin: EdgeInsets.all(20.h),
              padding: EdgeInsets.all(40.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                image: DecorationImage(
                  image: AssetImage(AppImages.background),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    AppColors.primary.withAlpha(200),
                    BlendMode.srcATop,
                  ),
                ),
              ),

              child: Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    text: 'WELCOME BACK!\n',
                    style: CustomTextStyle.size20W600(
                      color: Colors.white,
                    ).copyWith(fontSize: 50.sp),
                    children: [
                      TextSpan(
                        text: 'Ready to learn something new today?',
                        style: CustomTextStyle.size20W500(
                          color: Colors.white,
                        ).copyWith(
                          fontSize: 23.sp,
                          fontWeight: FontWeight.w100,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileLayout() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(24.w),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 400.w),
          child: Container(
            padding: EdgeInsets.symmetric(
              vertical: 20.heightMultiplier,
            ),
            child: LoginForm(),
          ),
        ),
      ),
    );
  }
}
