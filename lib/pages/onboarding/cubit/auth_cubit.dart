import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:voca_voca/core/navigator/app_pages.dart';
import 'package:voca_voca/core/network/dio/api_exception.dart';
import 'package:voca_voca/core/preference/preference_helper.dart';
import 'package:voca_voca/core/repository/auth/auth_repository.dart';
import 'package:voca_voca/core/utils/custom_toast.dart';
import 'package:voca_voca/core/utils/common_enums.dart';
import 'package:voca_voca/main.dart';
import 'package:voca_voca/pages/onboarding/cubit/auth_state.dart';
import 'package:voca_voca/pages/onboarding/google_service/google_service.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthRepository repository;

  AuthCubit({required this.repository}) : super(AuthState.initial());

  Future<void> initialise() async {
    await checkAuthStatus();
  }

  void updateLoginEmail(String value) {
    emit(state.copyWith(loginemail: value, loginEmailError: ''));
  }

  void updateForgetEmail(String value) {
    emit(state.copyWith(forgotemail: value, forgotEmailError: ''));
  }

  void updateConfirmResetPassword(String value) {
    emit(state.copyWith(resetPassword: value, confirmResetPasswordError: ''));
  }

  void updateNewPassword(String value) {
    emit(state.copyWith(newPassword: value, newPasswordError: ''));
  }

  void updateLoginPassword(String value) {
    emit(state.copyWith(loginpassword: value, loginPasswordError: ''));
  }

  void updateFullName(String value) {
    emit(state.copyWith(fullName: value, fullNameError: ''));
  }

  void updateEmail(String value) {
    emit(state.copyWith(signupemail: value, signupEmailError: ''));
  }

  void updatePassword(String value) {
    emit(state.copyWith(password: value, signupPasswordError: ''));
  }

  void updateConfirmPassword(String value) {
    emit(state.copyWith(confirmPassword: value, confirmPasswordError: ''));
  }

  Future<void> login({required String email, required String password}) async {
    try {
      emit(state.copyWith(isLoading: true));
      final response = await repository.login(email: email, password: password);
      if (response.success) {
        final accessToken = response.data["accessToken"];
        final refreshToken = response.data["refreshToken"];
        await PreferenceHelper.setAccessToken(accessToken);
        await PreferenceHelper.setRefreshToken(refreshToken);
        await repository.getUserProfile();
        Pages.appRouter.goNamed(Routes.homePage);
        callInit();
        customToast(message: "Login successful", isSuccess: true);
      }
    } on ApiException catch (e) {
      customToast(message: e.message);
    } finally {
      emit(state.copyWith(isLoading: false, isLoggedIn: true));
    }
  }

  Future<void> checkAuthStatus() async {
    try {
      final token = await PreferenceHelper.getAccessToken();
      if (token != null) {
        await repository.getUserProfile();
        emit(state.copyWith(isLoggedIn: true));
      } else {
        emit(state.copyWith(isLoggedIn: false));
      }
    } catch (e) {
      debugPrint("Error checking auth status: $e");
      emit(state.copyWith(isLoggedIn: false));
    }
  }

  void toggleLoginPasswordIcon({required ShowPassword toggle}) {
    if (toggle == ShowPassword.login) {
      emit(state.copyWith(showLoginPassword: !state.showLoginPassword));
    }
    if (toggle == ShowPassword.signUp) {
      emit(state.copyWith(showSignUpPassword: !state.showSignUpPassword));
    }
    if (toggle == ShowPassword.confiSignUp) {
      emit(
        state.copyWith(showConfSignUpPassword: !state.showConfSignUpPassword),
      );
    }
    if (toggle == ShowPassword.restPassword) {
      emit(state.copyWith(showResetPassword: !state.showResetPassword));
    }
    if (toggle == ShowPassword.confirmResetPassword) {
      emit(
        state.copyWith(
          showConfirmResetPassword: !state.showConfirmResetPassword,
        ),
      );
    }
  }

  Future<void> signInWithGoogle() async {
    if (kIsWeb) {
      signInWithGoogleWeb();
      return;
    } else {
      try {
        final data = await GoogleService().signInWithGoogle();
        if (data?.id.isNotEmpty == true) {
          emit(state.copyWith(googleLoginApiStatus: ApiStatus.loading));
          final response = await repository.signWithGmail(
            email: data?.email ?? '',
            verified: true,
            name: data?.displayName ?? '',
            profileImage: data?.photoUrl ?? '',
            id: data?.id ?? '',
          );
          if (response.success) {
            final accessToken = response.data["accessToken"];
            final refreshToken = response.data["refreshToken"];
            await PreferenceHelper.setAccessToken(accessToken);
            await PreferenceHelper.setRefreshToken(refreshToken);
            await repository.getUserProfile();
            Pages.appRouter.goNamed(Routes.homePage);
            callInit();
          }
          customToast(message: response.message, isSuccess: true);
          emit(state.copyWith(googleLoginApiStatus: ApiStatus.success));
        }
      } on ApiException catch (e) {
        customToast(message: e.message);
        emit(state.copyWith(googleLoginApiStatus: ApiStatus.failed));
      }
    }
  }

  Future<void> signInWithGoogleWeb() async {
    try {
      await auth.signOut();
      final authProvider =
          GoogleAuthProvider()
            ..setCustomParameters({'prompt': 'select_account'});
      final user = await auth.signInWithPopup(authProvider);
      log('$user');
      if (user.user?.uid.isNotEmpty == true) {
        emit(state.copyWith(googleLoginApiStatus: ApiStatus.loading));
        final response = await repository.signWithGmail(
          email: user.user?.email ?? '',
          id: user.user?.uid ?? '',
          verified: user.user?.emailVerified ?? false,
          name: user.user?.displayName ?? '',
          profileImage: user.user?.photoURL ?? '',
        );
        if (response.success) {
          final accessToken = response.data["accessToken"];
          final refreshToken = response.data["refreshToken"];
          await PreferenceHelper.setAccessToken(accessToken);
          await PreferenceHelper.setRefreshToken(refreshToken);
          await repository.getUserProfile();
          Pages.appRouter.goNamed(Routes.homePage);
          callInit();
        }
        customToast(message: response.message, isSuccess: true);
        emit(state.copyWith(googleLoginApiStatus: ApiStatus.success));
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'popup-closed-by-user') {
        log('Google Sign-In popup was closed by the user.');
        return;
      }
      customToast(message: e.message ?? 'Authentication error');
      emit(state.copyWith(googleLoginApiStatus: ApiStatus.int));
    } on ApiException catch (e) {
      customToast(message: e.message);
      emit(state.copyWith(googleLoginApiStatus: ApiStatus.failed));
    }
  }

  Future<void> signInWithApple() async {
    try {
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      final userData = credential;

      if (userData.identityToken?.isNotEmpty == true) {
        emit(state.copyWith(appleLoginApiStatus: ApiStatus.loading));
        final response = await repository.appleSignIn(
          email: userData.email ?? '',
          id: userData.userIdentifier ?? '',
          verified: true,
          name: userData.givenName ?? '',
        );
        if (response.success) {
          final accessToken = response.data["accessToken"];
          final refreshToken = response.data["refreshToken"];
          await PreferenceHelper.setAccessToken(accessToken);
          await PreferenceHelper.setRefreshToken(refreshToken);
          await repository.getUserProfile();
          Pages.appRouter.goNamed(Routes.homePage);
          callInit();
        }
        customToast(message: response.message, isSuccess: true);
        emit(state.copyWith(appleLoginApiStatus: ApiStatus.success));
      }
    } on SignInWithAppleAuthorizationException catch (e) {
      if (e.code == AuthorizationErrorCode.canceled) {
        log("Apple sign-in canceled by user");
        customToast(message: e.message);
        return;
      } else {
        log("Apple sign-in failed: ${e.code}");
        customToast(message: e.message);
      }
      emit(state.copyWith(appleLoginApiStatus: ApiStatus.int));
    } on ApiException catch (e) {
      log("Unexpected error during Apple sign-in: $e");
      customToast(message: e.message);
      emit(state.copyWith(appleLoginApiStatus: ApiStatus.failed));
    }
  }

  void signUp() async {
    try {
      final validateSignUpForm = await validateSignUp();
      if (validateSignUpForm) {
        emit(state.copyWith(isLoading: true));
        final response = await repository.createUser(
          name: state.fullName,
          email: state.signupemail,
          password: state.confirmPassword,
        );
        if (response.success) {
          await login(
            email: state.signupemail,
            password: state.confirmPassword,
          );
        }
      }
    } on ApiException catch (e) {
      customToast(message: e.message);
    } finally {
      emit(state.copyWith(isLoading: false));
    }
  }

  Future<bool> validateSignUp() async {
    String? fullNameError;
    String? signupEmailError;
    String? signupPasswordError;
    String? confirmPasswordError;

    if (state.fullName.trim().isEmpty) {
      fullNameError = 'Full name is required';
    }

    final emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");
    if (!emailRegex.hasMatch(state.signupemail.trim())) {
      signupEmailError = 'Invalid email address';
    }
    if (state.signupemail.trim().isEmpty) {
      signupEmailError = 'Email is required';
    }
    if (!RegExp(r'^(?=.*[A-Z]).{8,}$').hasMatch(state.password)) {
      signupPasswordError = 'Password must have 8+ chars & 1 uppercase';
    }

    if (state.password != state.confirmPassword) {
      confirmPasswordError = 'Passwords do not match';
    }

    final hasErrors = [
      fullNameError,
      signupEmailError,
      signupPasswordError,
      confirmPasswordError,
    ].any((e) => e != null);

    emit(
      state.copyWith(
        fullNameError: fullNameError ?? '',
        signupEmailError: signupEmailError ?? '',
        signupPasswordError: signupPasswordError ?? '',
        confirmPasswordError: confirmPasswordError ?? '',
      ),
    );

    return !hasErrors;
  }

  bool validateSignin() {
    String? loginEmailError;
    String? loginPasswordError;

    final emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");
    if (!emailRegex.hasMatch(state.loginemail.trim())) {
      loginEmailError = 'Invalid email address';
    }
    if (state.loginemail.isEmpty) {
      loginEmailError = 'Enter email address';
    }

    if (!RegExp(r'^(?=.*[A-Z]).{8,}$').hasMatch(state.loginpassword)) {
      loginPasswordError = 'Password must have 8+ chars & 1 uppercase';
    }
    if (state.loginpassword.isEmpty) {
      loginPasswordError = 'Enter password';
    }

    final hasErrors = [
      loginEmailError,
      loginPasswordError,
    ].any((e) => e != null);

    emit(
      state.copyWith(
        loginEmailError: loginEmailError ?? '',
        loginPasswordError: loginPasswordError ?? '',
      ),
    );

    return !hasErrors;
  }

  void sendResetLink() async {
    try {
      final email = state.forgotemail.trim();

      final emailRegex = RegExp(
        r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
      );

      if (email.isEmpty || !emailRegex.hasMatch(email)) {
        emit(state.copyWith(loginEmailError: "Enter a valid email"));
        return;
      }

      emit(state.copyWith(isLoading: true, loginEmailError: ''));

      final response = await repository.forgotPassword(email: email);

      if (response.success) {
        customToast(
          message: "Reset link sent to your email.",
          isSuccess: response.success,
        );
        Pages.appRouter.goNamed(Routes.loginScreen);
      } else {
        customToast(message: response.message);
      }
    } on ApiException catch (e) {
      customToast(message: e.message);
    } finally {
      emit(state.copyWith(isLoading: false));
    }
  }

  void resetPassword({
    required String newPassword,
    required String userId,
  }) async {
    try {
      if (!RegExp(r'^(?=.*[A-Z]).{8,}$').hasMatch(newPassword)) {
        emit(
          state.copyWith(
            newPasswordError: 'New password must have 8+ chars & 1 uppercase',
          ),
        );
        return;
      }
      if (state.newPassword != state.resetPassword) {
        emit(state.copyWith(newPasswordError: "Passwords do not match"));
        return;
      }
      emit(state.copyWith(resetPasswordApiStatus: ApiStatus.loading));

      final response = await repository.resetPassword(
        newPassword: newPassword,
        userId: userId,
      );

      if (response.success) {
        customToast(
          message: "Password reset successfully.",
          isSuccess: response.success,
        );
        Pages.appRouter.goNamed(Routes.loginScreen);
      } else {
        customToast(message: response.message);
      }
      emit(state.copyWith(resetPasswordApiStatus: ApiStatus.success));
    } on ApiException catch (e) {
      emit(state.copyWith(resetPasswordApiStatus: ApiStatus.failed));
      customToast(message: e.message);
    }
  }

  void callInit() {
    emit(AuthState.initial());
  }
}
