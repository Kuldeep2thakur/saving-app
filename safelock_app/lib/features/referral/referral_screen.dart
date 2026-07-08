// lib/features/referral/referral_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/widgets/app_app_bar.dart';
import '../../core/widgets/app_button.dart';

import '../../core/utils/formatters.dart';

class ReferralScreen extends StatelessWidget {
  const ReferralScreen({super.key});

  static const String _code = 'SAFELOCK123';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppCustomAppBar(title: AppStrings.referEarn),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: AppSpacing.xl.h),

            // Hero
            Text('🎁', style: TextStyle(fontSize: 80.sp))
                .animate()
                .scale(duration: 600.ms, curve: Curves.elasticOut)
                .fadeIn(),

            SizedBox(height: AppSpacing.base.h),

            Text('Invite Friends & Earn',
                style: AppTextStyles.headlineLarge,
                textAlign: TextAlign.center)
                .animate().slideY(begin: 0.3, delay: 100.ms).fadeIn(delay: 100.ms),

            SizedBox(height: 8.h),

            Text(
              'Invite your friends to SafeLock and\nearn ₹100 for each referral!',
              style: AppTextStyles.bodyMedium,
              textAlign: TextAlign.center,
            ).animate().fadeIn(delay: 200.ms),

            SizedBox(height: AppSpacing.xxl.h),

            // Referral code card
            Container(
              padding: EdgeInsets.all(AppSpacing.xl.r),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl.r),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadowColor.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(AppStrings.referralCode,
                      style: AppTextStyles.labelMedium),
                  SizedBox(height: 12.h),
                  Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: 24.w, vertical: 16.h),
                    decoration: BoxDecoration(
                      color: AppColors.primarySurface,
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusLg.r),
                      border: Border.all(
                          color: AppColors.primary.withOpacity(0.3),
                          width: 1.5,
                          style: BorderStyle.solid),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _code,
                          style: AppTextStyles.headlineMedium
                              .copyWith(color: AppColors.primary, letterSpacing: 4),
                        ),
                        SizedBox(width: 12.w),
                        GestureDetector(
                          onTap: () {
                            Clipboard.setData(
                                const ClipboardData(text: _code));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Code copied to clipboard!'),
                                backgroundColor: AppColors.success,
                              ),
                            );
                          },
                          child: Icon(Icons.copy_rounded,
                              color: AppColors.primary, size: 20.sp),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.2, delay: 300.ms).fadeIn(delay: 300.ms),

            SizedBox(height: AppSpacing.xl.h),

            // Invite button
            AppPrimaryButton(
              label: '${AppStrings.inviteNow}  🚀',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Share link copied!'),
                    backgroundColor: AppColors.primary,
                  ),
                );
              },
            ).animate().slideY(begin: 0.2, delay: 400.ms).fadeIn(delay: 400.ms),

            SizedBox(height: AppSpacing.xl.h),

            // Earnings summary
            Container(
              padding: EdgeInsets.all(AppSpacing.base.r),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _EarningsItem(label: 'Total Referrals', value: '12'),
                  Container(
                      width: 1, height: 40.h, color: Colors.white30),
                  _EarningsItem(
                    label: 'Total Earned',
                    value: AppFormatters.currency(2490),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.2, delay: 500.ms).fadeIn(delay: 500.ms),

            SizedBox(height: AppSpacing.xl.h),

            // How it works
            Container(
              padding: EdgeInsets.all(AppSpacing.base.r),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
                boxShadow: [
                  BoxShadow(
                      color: AppColors.shadowColor.withOpacity(0.06),
                      blurRadius: 8),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('How It Works', style: AppTextStyles.headlineSmall),
                  SizedBox(height: AppSpacing.md.h),
                  ...[
                    ('1️⃣', 'Share your referral code with friends'),
                    ('2️⃣', 'Friend signs up and creates a savings goal'),
                    ('3️⃣', 'You earn ₹100 when they make first deposit'),
                  ].map((item) => Padding(
                        padding: EdgeInsets.only(bottom: 10.h),
                        child: Row(
                          children: [
                            Text(item.$1, style: TextStyle(fontSize: 20.sp)),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Text(item.$2,
                                  style: AppTextStyles.bodyMedium
                                      .copyWith(color: AppColors.textPrimary)),
                            ),
                          ],
                        ),
                      )),
                ],
              ),
            ).animate().slideY(begin: 0.2, delay: 600.ms).fadeIn(delay: 600.ms),

            SizedBox(height: AppSpacing.xxl.h),
          ],
        ),
      ),
    );
  }
}

class _EarningsItem extends StatelessWidget {
  final String label;
  final String value;
  const _EarningsItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: AppTextStyles.amountSmall.copyWith(color: Colors.white)),
        SizedBox(height: 4.h),
        Text(label,
            style:
                AppTextStyles.caption.copyWith(color: Colors.white70)),
      ],
    );
  }
}
