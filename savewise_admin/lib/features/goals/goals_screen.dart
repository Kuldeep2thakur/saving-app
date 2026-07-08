// lib/features/goals/goals_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/formatters.dart';

class GoalsScreen extends StatelessWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock goal aggregations
    final List<Map<String, dynamic>> mockGoals = [
      {'name': 'Goa Trip', 'emoji': '✈️', 'count': 142, 'totalSaved': 1245000.0, 'progress': 0.65},
      {'name': 'New Laptop', 'emoji': '💻', 'count': 89, 'totalSaved': 945000.0, 'progress': 0.72},
      {'name': 'Emergency Fund', 'emoji': '🏥', 'count': 324, 'totalSaved': 3450000.0, 'progress': 0.88},
      {'name': 'Wedding Savings', 'emoji': '💍', 'count': 56, 'totalSaved': 2800000.0, 'progress': 0.45},
      {'name': 'Home Loan Down', 'emoji': '🏠', 'count': 94, 'totalSaved': 6200000.0, 'progress': 0.30},
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.screenPadding.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Analytics metrics row
            Row(
              children: [
                _buildGoalMetric('Active Goals', '705', AppColors.primaryBlue),
                SizedBox(width: 12.w),
                _buildGoalMetric('Avg. Progress', '62.4%', AppColors.success),
              ],
            ).animate().slideY(begin: 0.1).fadeIn(),

            SizedBox(height: AppSpacing.lg.h),

            Text('Goal Categories Performance', style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold)),
            SizedBox(height: AppSpacing.sm.h),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: mockGoals.length,
              itemBuilder: (context, index) {
                final goal = mockGoals[index];
                final progress = goal['progress'] as double;
                return Card(
                  margin: EdgeInsets.only(bottom: 12.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
                    side: const BorderSide(color: AppColors.border),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(AppSpacing.base.r),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(goal['emoji'] as String, style: TextStyle(fontSize: 24.sp)),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(goal['name'] as String, style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.bold)),
                                  Text('${goal['count']} active subscriptions', style: AppTextStyles.caption),
                                ],
                              ),
                            ),
                            Text(
                              AppFormatters.currency(goal['totalSaved'] as double),
                              style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        SizedBox(height: 12.h),
                        // Progress bar row
                        Row(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(4.r),
                                child: LinearProgressIndicator(
                                  value: progress,
                                  minHeight: 6.h,
                                  backgroundColor: AppColors.background,
                                  valueColor: const AlwaysStoppedAnimation(AppColors.primaryTeal),
                                ),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Text(AppFormatters.percent(progress * 100), style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.bold)),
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

  Widget _buildGoalMetric(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(AppSpacing.base.r),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: AppTextStyles.caption),
            SizedBox(height: 4.h),
            Text(value, style: AppTextStyles.headlineLarge.copyWith(color: color, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
