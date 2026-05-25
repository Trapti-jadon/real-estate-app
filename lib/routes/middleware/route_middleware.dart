import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Base middleware for auth/role guards — extend when adding authentication.
abstract class AppRouteMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    // TODO: Check auth state and redirect to login/splash when implemented.
    return null;
  }
}
