// lib/core/widgets/savings_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../constants/app_text_styles.dart';
import '../utils/formatters.dart';
import '../../models/savings_goal_model.dart';

/// Compact goal card used in dashboard and goals list
class GoalCard extends StatelessWidget {
  final SavingsGoalModel goal;
  final VoidCallback? onTap;
  final bool isCompact;

  const GoalCard({
    super.key,
    required this.goal,
    this.onTap,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(AppSpacing.cardPadding.r),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowColor.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Emoji icon container
            Container(
              width: 48.w,
              height: 48.w,
              decoration: BoxDecoration(
                color: goal.color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
              ),
              child: Center(
                child: Text(goal.emoji, style: TextStyle(fontSize: 22.sp)),
              ),
            ),
            SizedBox(width: 12.w),
            // Goal info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(goal.name,
                            style: AppTextStyles.titleMedium,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                      ),
                      if (goal.isLocked)
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 8.w, vertical: 2.h),
                          decoration: BoxDecoration(
                            color: AppColors.warningLight,
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusRound.r),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.lock_rounded,
                                  size: 10.sp,
                                  color: AppColors.warning),
                              SizedBox(width: 3.w),
                              Text(
                                'Locked',
                                style: AppTextStyles.caption.copyWith(
                                    color: AppColors.warning,
                                    fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  // Progress bar
                  ClipRRect(
                    borderRadius:
                        BorderRadius.circular(AppSpacing.radiusRound.r),
                    child: LinearProgressIndicator(
                      value: goal.progress,
                      minHeight: 5.h,
                      backgroundColor: goal.color.withOpacity(0.12),
                      valueColor: AlwaysStoppedAnimation(goal.color),
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppFormatters.currency(goal.savedAmount),
                        style: AppTextStyles.titleSmall
                            .copyWith(color: goal.color),
                      ),
                      Text(
                        '${AppFormatters.percent(goal.progress * 100)} of ${AppFormatters.currency(goal.targetAmount)}',
                        style: AppTextStyles.labelSmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: 8.w),
            Icon(Icons.arrow_forward_ios_rounded,
                size: 14.sp, color: AppColors.textTertiary),
          ],
        ),
      ),
    );
  }
}

/// Total Savings hero card with gradient background
class TotalSavingsCard extends StatelessWidget {
  final double totalSaved;
  final double monthlyChange;
  final String userName;

  const TotalSavingsCard({
    super.key,
    required this.totalSaved,
    required this.monthlyChange,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.xl.r),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total Locked Savings',
                style: AppTextStyles.bodyMedium
                    .copyWith(color: Colors.white.withOpacity(0.8)),
              ),
              Container(
                padding:
                    EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius:
                      BorderRadius.circular(AppSpacing.radiusRound.r),
                ),
                child: Row(
                  children: [
                    Icon(Icons.trending_up_rounded,
                        color: AppColors.success, size: 14.sp),
                    SizedBox(width: 4.w),
                    Text(
                      '+₹${monthlyChange.toStringAsFixed(0)} this month',
                      style: AppTextStyles.labelSmall.copyWith(
                          color: Colors.white, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            AppFormatters.currency(totalSaved),
            style: AppTextStyles.amountHero,
          ),
          SizedBox(height: 4.h),
          Row(
            children: [
              Icon(Icons.verified_rounded, color: AppColors.success, size: 14.sp),
              SizedBox(width: 4.w),
              Text(
                'Across 5 active goals',
                style: AppTextStyles.bodySmall
                    .copyWith(color: Colors.white.withOpacity(0.8)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
