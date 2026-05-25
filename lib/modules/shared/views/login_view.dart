import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:real_estate_app/modules/shared/controllers/login_controller.dart';
import 'package:real_estate_app/modules/shared/widgets/login/login_header.dart';
import 'package:real_estate_app/modules/shared/widgets/login/login_text_field.dart';
import 'package:real_estate_app/modules/shared/widgets/login/social_login_button.dart';
import 'package:real_estate_app/shared/widgets/buttons/app_button.dart';
import 'package:real_estate_app/theme/app_colors.dart';
import 'package:real_estate_app/theme/app_spacing.dart';
import 'package:real_estate_app/theme/text_styles.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const LoginHeader(),
            Transform.translate(
              offset: Offset(0, -24.h),
              child: _LoginFormCard(controller: controller),
            ),
          ],
        ),
      ),
    );
  }
}

class _LoginFormCard extends StatelessWidget {
  const _LoginFormCard({required this.controller});

  final LoginController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: AppSpacing.pagePaddingH.w),
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg.w,
        AppSpacing.xl.h,
        AppSpacing.lg.w,
        AppSpacing.xl.h,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXl.r),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 32,
            offset: const Offset(0, -8),
          ),
        ],
      ),
      child: Form(
        key: controller.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Sign In',
              style: AppTextStyles.headlineSmall(),
            ),
            SizedBox(height: AppSpacing.xs.h),
            Text(
              'Enter your credentials to access your account',
              style: AppTextStyles.bodyMedium(),
            ),
            SizedBox(height: AppSpacing.xl.h),
            LoginTextField(
              controller: controller.emailController,
              label: 'Email',
              hint: 'you@example.com',
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
            ),
            SizedBox(height: AppSpacing.lg.h),
            Obx(
              () => LoginTextField(
                controller: controller.passwordController,
                label: 'Password',
                hint: 'Enter your password',
                obscureText: controller.obscurePassword.value,
                textInputAction: TextInputAction.done,
                suffixIcon: controller.obscurePassword.value
                    ? Iconsax.eye_slash
                    : Iconsax.eye,
                onSuffixTap: controller.togglePasswordVisibility,
              ),
            ),
            SizedBox(height: AppSpacing.md.h),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  'Forgot password?',
                  style: AppTextStyles.labelMedium(color: AppColors.primary),
                ),
              ),
            ),
            SizedBox(height: AppSpacing.lg.h),
            Obx(
              () => AppButton(
                label: 'Sign In',
                isLoading: controller.isLoading.value,
                onPressed: controller.signIn,
              ),
            ),
            SizedBox(height: AppSpacing.lg.h),
            _OrDivider(),
            SizedBox(height: AppSpacing.lg.h),
            Obx(
              () => SocialLoginButton(
                label: 'Continue with Google',
                isLoading: controller.isGoogleLoading.value,
                onPressed: controller.signInWithGoogle,
                icon: _GoogleIcon(),
              ),
            ),
            SizedBox(height: AppSpacing.lg.h),
            Center(
              child: TextButton(
                onPressed: controller.goToRoleSelection,
                child: Text(
                  'Continue as guest',
                  style: AppTextStyles.labelLarge(color: AppColors.textSecondary),
                ),
              ),
            ),
            SizedBox(height: AppSpacing.sm.h),
          ],
        ),
      ),
    );
  }
}

class _OrDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(color: AppColors.divider)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.w),
          child: Text(
            'or',
            style: AppTextStyles.bodySmall(color: AppColors.textTertiary),
          ),
        ),
        const Expanded(child: Divider(color: AppColors.divider)),
      ],
    );
  }
}

class _GoogleIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24.w,
      height: 24.w,
      alignment: Alignment.center,
      child: Text(
        'G',
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w700,
          color: const Color(0xFF4285F4),
        ),
      ),
    );
  }
}
