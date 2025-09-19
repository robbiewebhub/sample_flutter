import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:voca_voca/core/navigator/app_pages.dart';
import 'package:voca_voca/core/utils/bloc_observer/root_block_injection.dart';
import 'core/theme/app_size.dart';
import 'core/theme/app_theme.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    //For setting up the theme of the UI Overlay
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.dark,
        statusBarColor: Colors.transparent,
      ),
    );

    return MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(textScaler: const TextScaler.linear(1.0)),
      child: ScreenUtilInit(
        designSize: Size(size.width, size.height),
        builder: (BuildContext context, Widget? child) {
          return LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              return OrientationBuilder(
                builder: (BuildContext context, Orientation orientation) {
                  AppScreenUtil().init(constraints, orientation);
                  return RootBlocInjection(
                    child: MaterialApp.router(
                      title: '',
                      theme: AppTheme.lightTheme,
                      darkTheme: AppTheme.lightTheme,
                      debugShowCheckedModeBanner: false,
                      routerConfig: Pages.appRouter,
                      locale: const Locale("en"),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
