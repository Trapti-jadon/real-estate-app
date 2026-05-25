import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:real_estate_app/bindings/initial_binding.dart';
import 'package:real_estate_app/config/app_config.dart';
import 'package:real_estate_app/core/utils/logger.dart';
import 'package:real_estate_app/routes/app_pages.dart';
import 'package:real_estate_app/routes/app_routes.dart';
import 'package:real_estate_app/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await _initializeApp();

  runApp(const RealEstateApp());
}

Future<void> _initializeApp() async {
  await GetStorage.init();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  FlutterError.onError = (details) {
    AppLogger.error(
      details.exceptionAsString(),
      stackTrace: details.stack,
    );
    FlutterError.presentError(details);
  };

  AppLogger.info('${AppConfig.appName} v${AppConfig.appVersion} ready');
}

/// Root app: ScreenUtil + GetMaterialApp (Material 3, light theme).
class RealEstateApp extends StatelessWidget {
  const RealEstateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          title: AppConfig.appName,
          debugShowCheckedModeBanner: false,
          initialBinding: InitialBinding(),
          initialRoute: AppRoutes.splash,
          getPages: AppPages.routes,
          theme: AppTheme.lightTheme,
          themeMode: ThemeMode.light,
          defaultTransition: Transition.cupertino,
          transitionDuration: const Duration(milliseconds: 300),
          builder: (context, appChild) {
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: TextScaler.noScaling,
              ),
              child: appChild ?? const SizedBox.shrink(),
            );
          },
        );
      },
    );
  }
}
