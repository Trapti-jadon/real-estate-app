import 'package:get/get.dart';
import 'package:real_estate_app/core/utils/logger.dart';
import 'package:real_estate_app/routes/app_routes.dart';

/// Splash controller — auto-navigates to login after 2 seconds.
class SplashController extends GetxController {
  static const Duration splashDuration = Duration(seconds: 2);

  bool _hasNavigated = false;

  @override
  void onReady() {
    super.onReady();
    Future.delayed(splashDuration, _navigateToLogin);
  }

  void _navigateToLogin() {
    if (_hasNavigated || isClosed) return;
    _hasNavigated = true;

    AppLogger.debug('Splash → Login', tag: 'Navigation');
    Get.offAllNamed(AppRoutes.login);
  }

  @override
  void onClose() {
    _hasNavigated = true;
    super.onClose();
  }
}
