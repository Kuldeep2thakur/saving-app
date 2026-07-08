// lib/features/auth/login/login_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _onContinue() {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);
      Future.delayed(const Duration(milliseconds: 1200), () {
        if (mounted) {
          setState(() => _isLoading = false);
          context.push(AppRoutes.otp, extra: '+91 ${_phoneController.text}');
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 40.h),

                // Logo
                Container(
                  width: 72.w,
                  height: 72.w,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Icon(Icons.lock_rounded,
                      color: Colors.white, size: 34.sp),
                )
                    .animate()
                    .scale(duration: 500.ms, curve: Curves.elasticOut)
                    .fadeIn(),

                SizedBox(height: AppSpacing.xl.h),

                Text(AppStrings.welcomeBack, style: AppTextStyles.headlineLarge)
                    .animate()
                    .slideY(begin: 0.3, duration: 400.ms, delay: 100.ms)
                    .fadeIn(delay: 100.ms),

                SizedBox(height: 6.h),

                Text(AppStrings.loginSubtitle, style: AppTextStyles.bodyMedium)
                    .animate()
                    .slideY(begin: 0.3, duration: 400.ms, delay: 200.ms)
                    .fadeIn(delay: 200.ms),

                SizedBox(height: AppSpacing.xxxl.h),

                // Illustration
                Container(
                  height: 180.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.primarySurface,
                    borderRadius:
                        BorderRadius.circular(AppSpacing.radiusXl.r),
                  ),
                  child: Center(
                    child: Text('🔐', style: TextStyle(fontSize: 80.sp))
                        .animate(onPlay: (c) => c.repeat(reverse: true))
                        .scaleXY(
                            begin: 1.0,
                            end: 1.08,
                            duration: 2000.ms,
                            curve: Curves.easeInOut),
                  ),
                ).animate().fadeIn(delay: 300.ms),

                SizedBox(height: AppSpacing.xxl.h),

                // Mobile number label
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(AppStrings.mobileNumber,
                      style: AppTextStyles.titleMedium),
                ),
                SizedBox(height: 10.h),

                // Phone field
                PhoneTextField(controller: _phoneController)
                    .animate()
                    .slideY(begin: 0.2, duration: 400.ms, delay: 400.ms)
                    .fadeIn(delay: 400.ms),

                SizedBox(height: AppSpacing.xl.h),

                // OTP button
                AppPrimaryButton(
                  label: AppStrings.continueWithOtp,
                  onPressed: _onContinue,
                  isLoading: _isLoading,
                ).animate().slideY(begin: 0.2, duration: 400.ms, delay: 500.ms).fadeIn(delay: 500.ms),

                SizedBox(height: AppSpacing.xl.h),

                // Divider
                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      child: Text(AppStrings.orContinueWith,
                          style: AppTextStyles.bodySmall),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),

                SizedBox(height: AppSpacing.xl.h),

                // Google button
                _GoogleSignInButton(onPressed: () => context.go(AppRoutes.home)),

                SizedBox(height: AppSpacing.xl.h),

                // Secured label
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.verified_user_rounded,
                        size: 14.sp, color: AppColors.textTertiary),
                    SizedBox(width: 6.w),
                    Text(AppStrings.securedByFirebase,
                        style: AppTextStyles.caption),
                  ],
                ),

                SizedBox(height: AppSpacing.xxl.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GoogleSignInButton extends StatelessWidget {
  final VoidCallback onPressed;
  const _GoogleSignInButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: AppSpacing.buttonHeightLg.h,
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowColor.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('G',
                style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF4285F4))),
            SizedBox(width: 10.w),
            Text(AppStrings.continueWithGoogle,
                style: AppTextStyles.titleMedium),
          ],
        ),
      ),
    );
  }
}
