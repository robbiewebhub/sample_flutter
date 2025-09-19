// retry_interceptor.dart
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:voca_voca/core/constants/api_url.dart';
import 'package:voca_voca/core/navigator/app_pages.dart';
import 'package:voca_voca/core/network/retry/connection_failure_handler.dart';
import 'package:voca_voca/core/network/retry/retry_condition.dart';
import 'package:voca_voca/core/network/retry/retry_manager.dart';
import 'package:voca_voca/core/preference/preference_helper.dart';

class RetryOnConnectionChangeInterceptor extends Interceptor {
  final RetryCondition retryCondition;
  final RetryManager retryManager;
  final ConnectionFailureHandler failureHandler;
  final Dio dio;

  RetryOnConnectionChangeInterceptor({
    required this.retryCondition,
    required this.retryManager,
    required this.failureHandler,
    required this.dio,
  });

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    log("CustomInterceptor - Error: ${err.response}");
    if (err.response?.statusCode == 403) {
      _logoutAndRedirect();
      return;
    }
    if (err.response?.statusCode == 401) {
      try {
        await PreferenceHelper.deleteAccessToken();
        final res = await _tryRefreshToken();
        if (res) {
          final newAccessToken = await PreferenceHelper.getAccessToken();
          err.requestOptions.headers['Authorization'] =
              'Bearer $newAccessToken';
          final response = await dio.fetch(err.requestOptions);
          return handler.resolve(response);
        }
        // else {
        //   log("Token refresh failed, redirect to login");
        //   _logoutAndRedirect();
        //   return handler.next(err);
        // }
      } catch (e) {
        log("Error during token refresh: $e");
        return handler.next(err);
      }
    }
    super.onError(err, handler);
  }

  Future<bool> _tryRefreshToken() async {
    try {
      final refreshToken = await PreferenceHelper.getRefreshToken();
      if (refreshToken == null) return false;

      final response = await dio.post(
        ApiConstants.refreshTokenUrl,
        data: {"refreshToken": refreshToken},
      );
      if (response.statusCode == 200) {
        log(response.data.toString());
        final data = response.data['data'];

        await PreferenceHelper.setAccessToken(data["accessToken"]);

        await PreferenceHelper.setRefreshToken(data["newRefreshToken"]);

        return true;
      }
    } catch (e) {
      _logoutAndRedirect();
      log("Token refresh failed: $e");
    }
    return false;
  }

  void _logoutAndRedirect() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final currentRoute =
          Pages.appRouter.routerDelegate.currentConfiguration.fullPath;
      if (!currentRoute.contains(Routes.loginScreen)) {
        PreferenceHelper.clearAllPreferences();
        Pages.appRouter.goNamed(Routes.loginScreen);
      }
    });
  }
}
