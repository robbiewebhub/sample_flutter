import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:voca_voca/core/navigator/app_pages.dart';
import 'package:voca_voca/core/utils/global_keys.dart';

/// Interface for handling connection failures
abstract class ConnectionFailureHandler {
  Future<void> handleNoInternet({
    required bool isServerDown,
    required Future<void> Function() onRetry,
  });
}

/// Default implementation of [ConnectionFailureHandler]
class DefaultConnectionFailureHandler implements ConnectionFailureHandler {
  @override
  Future<void> handleNoInternet({
    required bool isServerDown,
    required Future<void> Function() onRetry,
  }) async {
    final (currentPath, _) = getCurrentRouteAndArgs(GlobalKeys.navigatorKey);

    if (currentPath == Routes.noInternet) return;

    await GlobalKeys.navigatorKey.currentContext!.pushNamed(
      Routes.noInternet, // change the route name
      extra: (
        isServerDown,
        () async {
          await onRetry();

          final (route, _) = getCurrentRouteAndArgs(GlobalKeys.navigatorKey);
          if (route == 'Routes.noInternet') {
            GlobalKeys.navigatorKey.currentContext?.pop();
          }
        },
      ),
    );
  }
}

/// Utility to extract current route and arguments
(String?, Object?) getCurrentRouteAndArgs(
  GlobalKey<NavigatorState> navigatorKey,
) {
  String? currentPath;
  Object? args;
  navigatorKey.currentState?.popUntil((route) {
    currentPath = route.settings.name;
    args = route.settings.arguments;
    return true;
  });
  return (currentPath, args);
}
