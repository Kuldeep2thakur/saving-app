// lib/features/savings/deposit/payment_success_screen.dart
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
import '../../../core/utils/formatters.dart';

class PaymentSuccessScreen extends StatelessWidget {
  final Map<String, dynamic> args;
  const PaymentSuccessScreen({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    final amount = args['amount'] as double? ?? 0;
    final goalName = args['goalName'] as String? ?? '';
    final txnId = args['txnId'] as String? ?? '';

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),

              // Success animation circle
              Container(
                width: 120.w,
                height: 120.w,
                decoration: BoxDecoration(
                  color: AppColors.successLight,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Container(
                    width: 80.w,
                    height: 80.w,
                    decoration: const BoxDecoration(
                      color: AppColors.success,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.check_rounded,
                        color: Colors.white, size: 44.sp),
                  ),
                ),
              )
                  .animate()
                  .scale(
                      duration: 600.ms,
                      curve: Curves.elasticOut,
                      begin: const Offset(0, 0))
                  .fadeIn(duration: 300.ms),

              SizedBox(height: AppSpacing.xl.h),

              Text(
                AppStrings.paymentSuccessful,
                style: AppTextStyles.headlineLarge,
                textAlign: TextAlign.center,
              ).animate().slideY(begin: 0.3, delay: 300.ms).fadeIn(delay: 300.ms),

              SizedBox(height: 8.h),

              Text(
                '${AppStrings.paymentSuccessDesc} ${AppFormatters.currency(amount)}\n${AppStrings.intoYourGoal}',
                style: AppTextStyles.bodyMedium,
                textAlign: TextAlign.center,
              ).animate().fadeIn(delay: 400.ms),

              SizedBox(height: AppSpacing.xl.h),

              // Goal name banner
              Container(
                padding: EdgeInsets.all(AppSpacing.base.r),
                decoration: BoxDecoration(
                  color: AppColors.primarySurface,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('🎯', style: TextStyle(fontSize: 24.sp)),
                    SizedBox(width: 8.w),
                    Text(goalName, style: AppTextStyles.titleMedium),
                  ],
                ),
              ).animate().slideY(begin: 0.2, delay: 500.ms).fadeIn(delay: 500.ms),

              SizedBox(height: AppSpacing.xl.h),

              // Amount
              Text(
                AppFormatters.currency(amount),
                style: AppTextStyles.amountLarge
                    .copyWith(color: AppColors.success),
              ).animate().scale(
                  delay: 600.ms,
                  duration: 400.ms,
                  curve: Curves.easeOutBack,
                  begin: const Offset(0.8, 0.8)),

              SizedBox(height: AppSpacing.xl.h),

              // Transaction ID
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: 16.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
                ),
                child: Column(
                  children: [
                    Text('Transaction ID', style: AppTextStyles.caption),
                    SizedBox(height: 4.h),
                    Text(txnId,
                        style: AppTextStyles.labelMedium
                            .copyWith(color: AppColors.primary)),
                  ],
                ),
              ).animate().fadeIn(delay: 700.ms),

              const Spacer(),

              // Buttons
              AppPrimaryButton(
                label: AppStrings.viewGoal,
                onPressed: () {
                  context.go(AppRoutes.goalDetails, extra: 'g001');
                },
              ).animate().slideY(begin: 0.2, delay: 800.ms).fadeIn(delay: 800.ms),

              SizedBox(height: 12.h),

              AppOutlineButton(
                label: AppStrings.backToHome,
                onPressed: () => context.go(AppRoutes.home),
              ).animate().slideY(begin: 0.2, delay: 900.ms).fadeIn(delay: 900.ms),

              SizedBox(height: AppSpacing.xxl.h),
            ],
          ),
        ),
      ),
    );
  }
}
