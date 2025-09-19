import 'package:equatable/equatable.dart';
import 'package:voca_voca/core/utils/common_enums.dart';

class AuthState extends Equatable {
  final String fullName;
  final String signupemail;
  final String loginemail;
  final String loginpassword;
  final String password;
  final String confirmPassword;
  final bool isLoading;
  final bool isLoggedIn;
  final bool showLoginPassword;
  final bool showSignUpPassword;
  final bool showConfSignUpPassword;
  final String forgotemail;
  final String forgotEmailError;
  final String newPassword;
  final String newPasswordError;
  final String resetPassword;
  final String confirmResetPasswordError;
  final bool showResetPassword;
  final bool showConfirmResetPassword;
  final ApiStatus resetPasswordApiStatus;
  final ApiStatus appleLoginApiStatus;
  final ApiStatus googleLoginApiStatus;

  final String fullNameError;
  final String signupEmailError;
  final String loginEmailError;
  final String loginPasswordError;
  final String signupPasswordError;
  final String confirmPasswordError;

  const AuthState({
    required this.fullName,
    required this.signupemail,
    required this.loginemail,
    required this.loginpassword,
    required this.password,
    required this.confirmPassword,
    required this.isLoading,
    required this.isLoggedIn,
    required this.showLoginPassword,
    required this.showSignUpPassword,
    required this.forgotEmailError,
    required this.showConfSignUpPassword,
    required this.newPassword,
    required this.newPasswordError,
    required this.resetPassword,
    required this.confirmResetPasswordError,

    required this.fullNameError,
    required this.signupEmailError,
    required this.loginEmailError,
    required this.loginPasswordError,
    required this.signupPasswordError,
    required this.confirmPasswordError,
    required this.forgotemail,
    required this.showResetPassword,
    required this.showConfirmResetPassword,
    required this.resetPasswordApiStatus,
    required this.appleLoginApiStatus,
    required this.googleLoginApiStatus,
  });

  factory AuthState.initial() => const AuthState(
    fullName: '',
    signupemail: '',
    loginemail: '',
    loginpassword: '',
    password: '',
    confirmPassword: '',
    isLoading: false,
    forgotemail: '',
    forgotEmailError: '',
    newPassword: '',
    newPasswordError: '',

    fullNameError: '',
    signupEmailError: '',
    loginEmailError: '',
    loginPasswordError: '',
    signupPasswordError: '',
    confirmPasswordError: '',
    isLoggedIn: false,
    showLoginPassword: false,
    showSignUpPassword: false,
    showConfSignUpPassword: false,
    resetPassword: '',
    confirmResetPasswordError: '',
    showConfirmResetPassword: false,
    showResetPassword: false,
    resetPasswordApiStatus: ApiStatus.int,
    appleLoginApiStatus: ApiStatus.int,
    googleLoginApiStatus: ApiStatus.int,
  );

  AuthState copyWith({
    String? fullName,
    String? signupemail,
    String? loginemail,
    String? loginpassword,
    String? password,
    String? confirmPassword,
    bool? isLoading,
    String? forgotemail,

    String? fullNameError,
    String? signupEmailError,
    String? loginEmailError,
    String? forgotEmailError,
    String? loginPasswordError,
    String? signupPasswordError,
    String? confirmPasswordError,
    bool? isLoggedIn,
    bool? showLoginPassword,
    bool? showSignUpPassword,
    bool? showConfSignUpPassword,
    String? newPassword,
    String? newPasswordError,
    String? resetPassword,
    String? confirmResetPasswordError,
    bool? showResetPassword,
    bool? showConfirmResetPassword,
    ApiStatus? resetPasswordApiStatus,
    ApiStatus? googleLoginApiStatus,
    ApiStatus? appleLoginApiStatus,
  }) {
    return AuthState(
      fullName: fullName ?? this.fullName,
      loginemail: loginemail ?? this.loginemail,
      signupemail: signupemail ?? this.signupemail,
      loginpassword: loginpassword ?? this.loginpassword,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      isLoading: isLoading ?? this.isLoading,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      showConfSignUpPassword:
          showConfSignUpPassword ?? this.showConfSignUpPassword,
      showSignUpPassword: showSignUpPassword ?? this.showSignUpPassword,

      fullNameError: fullNameError ?? this.fullNameError,
      signupEmailError: signupEmailError ?? this.signupEmailError,
      loginEmailError: loginEmailError ?? this.loginEmailError,
      loginPasswordError: loginPasswordError ?? this.loginPasswordError,
      signupPasswordError: signupPasswordError ?? this.signupPasswordError,
      confirmPasswordError: confirmPasswordError ?? this.confirmPasswordError,
      showLoginPassword: showLoginPassword ?? this.showLoginPassword,
      forgotemail: forgotemail ?? this.forgotemail,
      forgotEmailError: forgotEmailError ?? this.forgotEmailError,
      newPassword: newPassword ?? this.newPassword,
      newPasswordError: newPasswordError ?? this.newPasswordError,
      resetPassword: resetPassword ?? this.resetPassword,
      confirmResetPasswordError:
          confirmResetPasswordError ?? this.confirmResetPasswordError,
      showResetPassword: showResetPassword ?? this.showResetPassword,
      showConfirmResetPassword:
          showConfirmResetPassword ?? this.showConfirmResetPassword,
      resetPasswordApiStatus:
          resetPasswordApiStatus ?? this.resetPasswordApiStatus,
      appleLoginApiStatus: appleLoginApiStatus ?? this.appleLoginApiStatus,
      googleLoginApiStatus: googleLoginApiStatus ?? this.googleLoginApiStatus,
    );
  }

  @override
  List<Object?> get props => [
    fullName,
    loginemail,
    signupemail,
    loginpassword,
    password,
    confirmPassword,
    isLoading,
    forgotemail,
    fullNameError,
    signupEmailError,
    loginEmailError,
    loginPasswordError,
    signupPasswordError,
    confirmPasswordError,
    isLoggedIn,
    showLoginPassword,
    showConfSignUpPassword,
    showSignUpPassword,
    forgotEmailError,
    newPassword,
    newPasswordError,
    resetPassword,
    confirmResetPasswordError,
    showResetPassword,
    showConfirmResetPassword,
    resetPasswordApiStatus,
    appleLoginApiStatus,
    googleLoginApiStatus,
  ];
}
