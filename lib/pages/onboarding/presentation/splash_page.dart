import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:voca_voca/components/common_widgets/common_background.dart';
import 'package:voca_voca/core/constants/app_images.dart';
import 'package:voca_voca/core/navigator/app_pages.dart';
import 'package:voca_voca/core/theme/app_colors.dart';
import 'package:voca_voca/core/theme/app_text_styles.dart';
import 'package:voca_voca/pages/onboarding/cubit/auth_cubit.dart';
import 'package:voca_voca/pages/onboarding/cubit/auth_state.dart';
// your routes

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;
  late AuthCubit authCubit;

  @override
  void initState() {
    authCubit = context.read<AuthCubit>();

    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );

    _animation = Tween<Offset>(
      begin: const Offset(0, 0.7),
      end: const Offset(0, 0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _controller.forward();
    authCubit.initialise();

    authCubit.initialise().then((_) {
      Future.delayed(const Duration(seconds: 2)).then((_) {
        _navigateBasedOnAuthState(authCubit.state);
      });
    });
    super.initState();
  }

  void _navigateBasedOnAuthState(AuthState state) {
    if (state.isLoggedIn) {
      if (Pages.appRouter.state.path != Routes.homePage) {
        context.goNamed(Routes.homePage);
      }
    } else {
      if (Pages.appRouter.state.path != Routes.loginScreen) {
        context.goNamed(Routes.loginScreen);
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CommonBackground(
      showSafeArea: false,
      child: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primary, AppColors.primary2],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(
              child: Opacity(
                opacity: 0.05,
                child: SvgPicture.asset(
                  AppImages.splashImage,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Animated logo
            SlideTransition(
              position: _animation,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(AppIcons.appLogo),
                  Text(
                    "",
                    style: CustomTextStyle.size20W500(
                      color: AppColors.white100,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
