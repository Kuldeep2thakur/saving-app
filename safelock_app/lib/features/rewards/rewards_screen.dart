// lib/features/rewards/rewards_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/widgets/app_app_bar.dart';
import '../../dummy_data/dummy_data.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  static const List<Map<String, dynamic>> _badges = [
    {'emoji': '🥇', 'label': 'First Save', 'earned': true},
    {'emoji': '🔥', 'label': '30-Day Streak', 'earned': true},
    {'emoji': '💎', 'label': 'Diamond Saver', 'earned': false},
    {'emoji': '🚀', 'label': 'Goal Crusher', 'earned': false},
    {'emoji': '🌟', 'label': 'Top Earner', 'earned': false},
    {'emoji': '🏆', 'label': 'Champion', 'earned': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppCustomAppBar(title: AppStrings.rewards),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.screenPadding.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: AppSpacing.sm.h),

            // Points card
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(AppSpacing.xl.r),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl.r),
              ),
              child: Column(
                children: [
                  Text('⭐', style: TextStyle(fontSize: 48.sp)),
                  SizedBox(height: 8.h),
                  Text(
                    '${DummyData.currentUser.rewardPoints}',
                    style: AppTextStyles.amountHero,
                  ),
                  Text(
                    AppStrings.yourPoints,
                    style: AppTextStyles.bodyMedium
                        .copyWith(color: Colors.white70),
                  ),
                  SizedBox(height: 16.h),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusRound.r),
                    ),
                    child: Text(
                      'Redeem Points',
                      style: AppTextStyles.titleSmall
                          .copyWith(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.2).fadeIn(),

            SizedBox(height: AppSpacing.xl.h),

            // Badges
            Text(AppStrings.yourBadges, style: AppTextStyles.headlineSmall),
            SizedBox(height: AppSpacing.md.h),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 12.h,
                crossAxisSpacing: 12.w,
                childAspectRatio: 0.9,
              ),
              itemCount: _badges.length,
              itemBuilder: (context, i) {
                final badge = _badges[i];
                final earned = badge['earned'] as bool;
                return Container(
                  padding: EdgeInsets.all(AppSpacing.md.r),
                  decoration: BoxDecoration(
                    color: earned ? AppColors.surface : AppColors.surfaceVariant,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
                    border: Border.all(
                      color: earned
                          ? AppColors.accent.withOpacity(0.3)
                          : AppColors.border,
                    ),
                    boxShadow: earned
                        ? [
                            BoxShadow(
                              color: AppColors.shadowColor.withOpacity(0.08),
                              blurRadius: 8,
                            )
                          ]
                        : [],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Opacity(
                        opacity: earned ? 1.0 : 0.35,
                        child: Text(
                          badge['emoji'] as String,
                          style: TextStyle(fontSize: 36.sp),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        badge['label'] as String,
                        style: AppTextStyles.labelSmall.copyWith(
                          color: earned
                              ? AppColors.textPrimary
                              : AppColors.textTertiary,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                      ),
                    ],
                  ),
                ).animate().scale(
                    duration: 400.ms,
                    delay: Duration(milliseconds: 100 * i),
                    curve: Curves.easeOutBack,
                    begin: const Offset(0.8, 0.8));
              },
            ),

            SizedBox(height: AppSpacing.xl.h),

            // Milestones
            Text(AppStrings.milestones, style: AppTextStyles.headlineSmall),
            SizedBox(height: AppSpacing.md.h),

            ...DummyData.milestones.asMap().entries.map((entry) {
              final i = entry.key;
              final m = entry.value;
              final completed = m['completed'] as bool;
              return Container(
                margin: EdgeInsets.only(bottom: 10.h),
                padding: EdgeInsets.all(AppSpacing.base.r),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
                  border: Border.all(
                    color: completed
                        ? AppColors.success.withOpacity(0.3)
                        : AppColors.border,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44.w,
                      height: 44.w,
                      decoration: BoxDecoration(
                        color: completed
                            ? AppColors.successLight
                            : AppColors.surfaceVariant,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        completed ? Icons.check_rounded : Icons.lock_outline_rounded,
                        color: completed
                            ? AppColors.success
                            : AppColors.textTertiary,
                        size: 20.sp,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(m['title'] as String,
                              style: AppTextStyles.titleSmall),
                          if (m['date'] != null)
                            Text('Achieved on ${m['date']}',
                                style: AppTextStyles.caption),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 10.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: completed
                            ? AppColors.successLight
                            : AppColors.surfaceVariant,
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusRound.r),
                      ),
                      child: Text(
                        m['points'] as String,
                        style: AppTextStyles.labelSmall.copyWith(
                          color: completed
                              ? AppColors.success
                              : AppColors.textTertiary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().slideX(
                  begin: 0.1,
                  delay: Duration(milliseconds: 100 * i),
                  duration: 300.ms);
            }),

            SizedBox(height: AppSpacing.xxl.h),
          ],
        ),
      ),
    );
  }
}
