// lib/features/savings/goal_details/maturity_success_screen.dart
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

class MaturitySuccessScreen extends StatelessWidget {
  const MaturitySuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),

              // Trophy emoji animated
              Text('🏆', style: TextStyle(fontSize: 100.sp))
                  .animate()
                  .scale(
                      duration: 700.ms,
                      curve: Curves.elasticOut,
                      begin: const Offset(0.2, 0.2))
                  .fadeIn(duration: 400.ms)
                  .then()
                  .animate(onPlay: (c) => c.repeat(reverse: true))
                  .scaleXY(begin: 1.0, end: 1.08, duration: 1500.ms),

              SizedBox(height: AppSpacing.xl.h),

              Text(
                AppStrings.congratulations,
                style: AppTextStyles.displayMedium,
                textAlign: TextAlign.center,
              ).animate().slideY(begin: 0.3, delay: 400.ms).fadeIn(delay: 400.ms),

              SizedBox(height: 8.h),

              Text(
                AppStrings.goalMatured,
                style: AppTextStyles.bodyMedium,
                textAlign: TextAlign.center,
              ).animate().fadeIn(delay: 500.ms),

              SizedBox(height: AppSpacing.xxl.h),

              // Amount bubble
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: 32.w, vertical: 24.h),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      AppStrings.totalAmount,
                      style: AppTextStyles.bodyMedium
                          .copyWith(color: Colors.white70),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      AppFormatters.currency(100000),
                      style: AppTextStyles.amountHero,
                    ),
                  ],
                ),
              )
                  .animate()
                  .scale(
                      delay: 600.ms,
                      duration: 400.ms,
                      curve: Curves.easeOutBack,
                      begin: const Offset(0.8, 0.8))
                  .fadeIn(delay: 600.ms),

              SizedBox(height: AppSpacing.xxl.h),

              // Confetti-like emoji row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: ['🎉', '⭐', '🎊', '✨', '🎉']
                    .asMap()
                    .entries
                    .map(
                      (e) => Text(e.value,
                              style: TextStyle(fontSize: 24.sp))
                          .animate()
                          .slideY(
                              begin: -0.5,
                              delay:
                                  Duration(milliseconds: 700 + e.key * 100),
                              duration: 400.ms)
                          .fadeIn(
                              delay: Duration(
                                  milliseconds: 700 + e.key * 100)),
                    )
                    .toList(),
              ),

              const Spacer(),

              AppPrimaryButton(
                label: 'Withdraw Funds',
                onPressed: () =>
                    context.pushReplacement(AppRoutes.withdraw, extra: 'g001'),
              ).animate().slideY(begin: 0.2, delay: 1200.ms).fadeIn(delay: 1200.ms),

              SizedBox(height: 12.h),

              AppOutlineButton(
                label: 'View Goal',
                onPressed: () => context.go(AppRoutes.goalDetails, extra: 'g001'),
              ).animate().slideY(begin: 0.2, delay: 1300.ms).fadeIn(delay: 1300.ms),

              SizedBox(height: AppSpacing.xxl.h),
            ],
          ),
        ),
      ),
    );
  }
}
