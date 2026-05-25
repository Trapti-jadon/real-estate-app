import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:real_estate_app/routes/app_routes.dart';

class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;
  final isGoogleLoading = false.obs;
  final obscurePassword = true.obs;

  void togglePasswordVisibility() => obscurePassword.toggle();

  Future<void> signIn() async {
    if (isLoading.value) return;
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 800));
    isLoading.value = false;
    Get.offAllNamed(AppRoutes.roleSelection);
  }

  Future<void> signInWithGoogle() async {
    if (isGoogleLoading.value) return;
    isGoogleLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 800));
    isGoogleLoading.value = false;
    Get.offAllNamed(AppRoutes.roleSelection);
  }

  void goToRoleSelection() => Get.offAllNamed(AppRoutes.roleSelection);

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
