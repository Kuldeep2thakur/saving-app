// lib/features/auth/otp/otp_screen.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_app_bar.dart';

class OtpScreen extends StatefulWidget {
  final String phone;
  const OtpScreen({super.key, required this.phone});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _otpController = TextEditingController();
  int _seconds = 60;
  Timer? _timer;
  bool _isVerifying = false;
  String _otp = '';

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_seconds == 0) {
        timer.cancel();
      } else {
        if (mounted) setState(() => _seconds--);
      }
    });
  }

  void _resendOtp() {
    setState(() => _seconds = 60);
    _startTimer();
  }

  void _verify() {
    if (_otp.length < 6) return;
    setState(() => _isVerifying = true);
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() => _isVerifying = false);
        context.go(AppRoutes.home);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: const AppCustomAppBar(title: AppStrings.verifyOtp),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding.w),
          child: Column(
            children: [
            SizedBox(height: AppSpacing.xxl.h),

            // Shield illustration
            Container(
              width: 100.w,
              height: 100.w,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Center(
                child: Icon(Icons.shield_rounded,
                    color: Colors.white, size: 48.sp),
              ),
            )
                .animate()
                .scale(duration: 500.ms, curve: Curves.elasticOut)
                .fadeIn(),

            SizedBox(height: AppSpacing.xl.h),

            Text(AppStrings.verifyOtp, style: AppTextStyles.headlineLarge)
                .animate()
                .slideY(begin: 0.3, duration: 400.ms, delay: 100.ms)
                .fadeIn(delay: 100.ms),

            SizedBox(height: 8.h),

            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: AppTextStyles.bodyMedium,
                children: [
                  const TextSpan(text: '${AppStrings.otpSentTo} '),
                  TextSpan(
                    text: widget.phone,
                    style: AppTextStyles.titleMedium
                        .copyWith(color: AppColors.primary),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 200.ms),

            SizedBox(height: AppSpacing.xxxl.h),

            // OTP input boxes
            PinCodeTextField(
              appContext: context,
              length: 6,
              controller: _otpController,
              onChanged: (v) => setState(() => _otp = v),
              onCompleted: (_) => _verify(),
              keyboardType: TextInputType.number,
              pinTheme: PinTheme(
                shape: PinCodeFieldShape.box,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
                fieldHeight: 56.h,
                fieldWidth: 48.w,
                activeFillColor: AppColors.primarySurface,
                selectedFillColor: AppColors.primarySurface,
                inactiveFillColor: AppColors.surfaceVariant,
                activeColor: AppColors.primary,
                selectedColor: AppColors.primary,
                inactiveColor: AppColors.border,
              ),
              enableActiveFill: true,
              textStyle: AppTextStyles.headlineMedium,
            ).animate().slideY(begin: 0.2, duration: 400.ms, delay: 300.ms).fadeIn(delay: 300.ms),

            SizedBox(height: AppSpacing.xl.h),

            // Resend timer
            _seconds > 0
                ? RichText(
                    text: TextSpan(
                      style: AppTextStyles.bodyMedium,
                      children: [
                        const TextSpan(text: 'Resend OTP in '),
                        TextSpan(
                          text: '00:${_seconds.toString().padLeft(2, '0')}',
                          style: AppTextStyles.titleSmall
                              .copyWith(color: AppColors.primary),
                        ),
                      ],
                    ),
                  )
                : TextButton(
                    onPressed: _resendOtp,
                    child: Text(
                      AppStrings.resendOtp,
                      style: AppTextStyles.titleSmall
                          .copyWith(color: AppColors.primary),
                    ),
                  ),

            SizedBox(height: AppSpacing.xxl.h),

            AppPrimaryButton(
              label: AppStrings.verifyAndProceed,
              onPressed: _otp.length == 6 ? _verify : null,
              isLoading: _isVerifying,
            ),

            SizedBox(height: AppSpacing.xl.h),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.lock_outline_rounded,
                    size: 14.sp, color: AppColors.textTertiary),
                SizedBox(width: 6.w),
                Text(AppStrings.otpExpiry, style: AppTextStyles.caption),
              ],
            ),
          ],
        ),
      ),
    ),
    );
  }
}
