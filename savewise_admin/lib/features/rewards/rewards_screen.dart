// lib/features/rewards/rewards_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock reward metrics
    final List<Map<String, dynamic>> rewards = [
      {'title': 'Welcome Bonus points', 'points': '100 pts', 'status': 'Active', 'type': 'Registration'},
      {'title': 'KYC verification completions', 'points': '200 pts', 'status': 'Active', 'type': 'Verification'},
      {'title': 'First savings lock achieved', 'points': '500 pts', 'status': 'Active', 'type': 'Savings Lock'},
      {'title': 'Anniversary referral rewards', 'points': '1000 pts', 'status': 'Maintenance', 'type': 'Referrals'},
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.screenPadding.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Reward configurations metrics
            Container(
              padding: EdgeInsets.all(AppSpacing.base.r),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildMetric('Total Campaigns', '4'),
                  Container(width: 1, height: 40.h, color: AppColors.border),
                  _buildMetric('Points Allocated', '18.4k'),
                ],
              ),
            ).animate().slideY(begin: 0.1).fadeIn(),

            SizedBox(height: AppSpacing.lg.h),

            Text('Active Loyalty Milestone Campaigns', style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold)),
            SizedBox(height: AppSpacing.sm.h),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: rewards.length,
              itemBuilder: (context, index) {
                final rew = rewards[index];
                final isActive = rew['status'] == 'Active';
                return Card(
                  margin: EdgeInsets.only(bottom: 12.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
                    side: const BorderSide(color: AppColors.border),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(AppSpacing.base.r),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(8.r),
                              decoration: BoxDecoration(
                                color: (isActive ? AppColors.success : AppColors.warning).withOpacity(0.08),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.card_giftcard_rounded,
                                color: isActive ? AppColors.success : AppColors.warning,
                                size: 20.sp,
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(rew['title'] as String, style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.bold)),
                                  Text('Type: ${rew['type']}', style: AppTextStyles.caption),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                              decoration: BoxDecoration(
                                color: isActive ? AppColors.successLight : AppColors.warningLight,
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                              child: Text(
                                rew['status'].toString().toUpperCase(),
                                style: AppTextStyles.overline.copyWith(
                                  color: isActive ? AppColors.success : AppColors.warning,
                                  fontSize: 8.sp,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Allocation Per User', style: AppTextStyles.caption),
                            Text(
                              rew['points'] as String,
                              style: AppTextStyles.titleSmall.copyWith(color: AppColors.primaryBlue, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ).animate().slideY(begin: 0.1, delay: Duration(milliseconds: 50 * index)).fadeIn();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetric(String label, String value) {
    return Column(
      children: [
        Text(label, style: AppTextStyles.caption),
        SizedBox(height: 4.h),
        Text(value, style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
