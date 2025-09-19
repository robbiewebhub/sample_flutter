import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:voca_voca/core/navigator/error_page.dart';
import 'package:voca_voca/core/preference/preference_helper.dart';
import 'package:voca_voca/core/utils/global_keys.dart';
import 'package:voca_voca/pages/dashboard/presentation/dashboard_page.dart';
import 'package:voca_voca/pages/home/presentation/home_page.dart';
import 'package:voca_voca/pages/onboarding/presentation/forget_password_page.dart';
import 'package:voca_voca/pages/onboarding/presentation/onboarding_page.dart';
import 'package:voca_voca/pages/onboarding/presentation/reset_password_page.dart';
import 'package:voca_voca/pages/onboarding/presentation/signup_page.dart';
import 'package:voca_voca/pages/onboarding/presentation/splash_page.dart';
import 'package:voca_voca/pages/practice/presentation/practice_page.dart';
import 'package:voca_voca/pages/profile/presentation/change_password.dart';
import 'package:voca_voca/pages/profile/presentation/privacy_policy_page.dart';
import 'package:voca_voca/pages/profile/presentation/profile_page.dart';
import 'package:voca_voca/pages/profile/presentation/support_page.dart';
import 'package:voca_voca/pages/profile/presentation/terms_of_use_page.dart';
import 'package:voca_voca/pages/saved_word/presentation/saved_word_page.dart';

part 'app_router.dart';

bool isInitialCheckDone = false;

class Pages {
  static GoRouter get appRouter => _appRouter;

  static Future<String?> _checkAuth(
    BuildContext context,
    GoRouterState state,
  ) async {
    final accessToken = await PreferenceHelper.getAccessToken();
    final isLoggedIn = accessToken?.isNotEmpty == true;

    final isAuthRoute = [
      Routes.loginScreen,
      Routes.signupScreen,
      Routes.forgetPasswordScreen,
      Routes.resetPassword,
    ].contains(state.matchedLocation);

    if (state.matchedLocation == Routes.splashPage) {
      return null;
    }

    if (!isLoggedIn && !isAuthRoute) {
      // Only redirect to login if not already there
      return state.matchedLocation == Routes.loginScreen
          ? null
          : Routes.loginScreen;
    }

    if (isLoggedIn && isAuthRoute) {
      // Don't bounce from login -> home if token is invalid
      return Routes.homePage;
    }

    return null;
  }

  static final GoRouter _appRouter = GoRouter(
    initialLocation: Routes.splashPage,
    navigatorKey: GlobalKeys.navigatorKey,
    // errorBuilder: (context, state) => ErrorPage(),
    redirect: (BuildContext context, GoRouterState state) async {
      return await _checkAuth(context, state);
    },

    routes: [
      GoRoute(
        path: Routes.splashPage,
        name: Routes.splashPage,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: Routes.errorPage,
        name: Routes.errorPage,
        builder: (context, state) => const ErrorPage(),
      ),
      GoRoute(
        path: Routes.resetPassword,
        name: Routes.resetPassword,
        builder: (context, state) {
          final token = state.uri.queryParameters['token'];
          return ResetPasswordPage(token: token);
        },
      ),
      GoRoute(
        path: Routes.loginScreen,
        name: Routes.loginScreen,
        builder: (context, state) => const VocaVocaLoginPage(),
      ),
      GoRoute(
        path: Routes.signupScreen,
        name: Routes.signupScreen,
        builder: (context, state) => const SignUpPage(),
      ),
      GoRoute(
        path: Routes.forgetPasswordScreen,
        name: Routes.forgetPasswordScreen,
        builder: (context, state) => const ForgetPasswordPage(),
      ),
      if (kIsWeb) ...[
        ShellRoute(
          navigatorKey: GlobalKeys.dashboardNavigatorKey,
          builder: (context, state, child) {
            return DashboardScreen(routerState: state, child: child);
          },
          routes: [
            GoRoute(
              path: Routes.homePage,
              name: Routes.homePage,
              builder: (context, state) => const HomePage(),
            ),
            GoRoute(
              path: Routes.profilePage,
              name: Routes.profilePage,
              builder: (context, state) => const ProfilePage(),
              routes: [
                GoRoute(
                  path: Routes.termsofuse,
                  name: Routes.termsofuse,
                  builder: (context, state) => const TermsOfUsePage(),
                ),
                GoRoute(
                  path: Routes.supportPage,
                  name: Routes.supportPage,
                  builder: (context, state) => const SupportPage(),
                ),
                GoRoute(
                  path: Routes.privacypolicy,
                  name: Routes.privacypolicy,
                  builder: (context, state) => const PrivacyPolicyPage(),
                ),
              ],
            ),
            GoRoute(
              path: Routes.practiceScreen,
              name: Routes.practiceScreen,
              builder: (context, state) => const PracticePage(),
            ),
            GoRoute(
              path: Routes.practiceWordByIdPath,
              name: Routes.practiceWordByIdPath,
              builder: (context, state) {
                final id = state.pathParameters['id'];
                return PracticePage(id: id);
              },
            ),

            GoRoute(
              path: Routes.savedWordPage,
              name: Routes.savedWordPage,
              builder: (context, state) => const SavedWordsPage(),
            ),
            GoRoute(
              path: Routes.changePasswordPage,
              name: Routes.changePasswordPage,
              builder: (context, state) => const ChangePassword(),
            ),
          ],
        ),
      ] else ...[
        ShellRoute(
          navigatorKey: GlobalKeys.dashboardNavigatorKey,
          builder: (context, state, child) {
            return DashboardScreen(routerState: state, child: child);
          },
          routes: [
            GoRoute(
              path: Routes.homePage,
              name: Routes.homePage,
              builder: (context, state) => const HomePage(),
            ),
            GoRoute(
              path: Routes.profilePage,
              name: Routes.profilePage,
              builder: (context, state) => const ProfilePage(),
              routes: [
                GoRoute(
                  path: Routes.termsofuse,
                  name: Routes.termsofuse,
                  builder: (context, state) => const TermsOfUsePage(),
                ),
                GoRoute(
                  path: Routes.supportPage,
                  name: Routes.supportPage,
                  builder: (context, state) => const SupportPage(),
                ),
                GoRoute(
                  path: Routes.privacypolicy,
                  name: Routes.privacypolicy,
                  builder: (context, state) => const PrivacyPolicyPage(),
                ),
              ],
            ),
            GoRoute(
              path: Routes.practiceScreen,
              name: Routes.practiceScreen,
              builder: (context, state) => const PracticePage(),
            ),
            GoRoute(
              path: Routes.practiceWordByIdPath,
              name: Routes.practiceWordByIdPath,
              builder: (context, state) {
                final id = state.pathParameters['id'];
                return PracticePage(id: id);
              },
            ),

            GoRoute(
              path: Routes.savedWordPage,
              name: Routes.savedWordPage,
              builder: (context, state) => const SavedWordsPage(),
            ),
            GoRoute(
              path: Routes.changePasswordPage,
              name: Routes.changePasswordPage,
              builder: (context, state) => const ChangePassword(),
            ),
          ],
        ),
      ],
    ],
  );
}
