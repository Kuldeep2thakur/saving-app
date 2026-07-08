// lib/features/savings/goals/savings_goals_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/widgets/savings_card.dart';
import '../../../core/widgets/app_button.dart';
import '../../../dummy_data/dummy_data.dart';
import '../../../models/savings_goal_model.dart';
import '../../../core/utils/formatters.dart';

class SavingsGoalsScreen extends StatefulWidget {
  const SavingsGoalsScreen({super.key});

  @override
  State<SavingsGoalsScreen> createState() => _SavingsGoalsScreenState();
}

class _SavingsGoalsScreenState extends State<SavingsGoalsScreen> {
  GoalStatus? _filter;

  List<SavingsGoalModel> get _filteredGoals {
    if (_filter == null) return DummyData.goals;
    return DummyData.goals.where((g) => g.status == _filter).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        title: Text(AppStrings.savingsGoals, style: AppTextStyles.headlineSmall),
        actions: [
          IconButton(
            onPressed: () => context.push(AppRoutes.createGoal),
            icon: Container(
              width: 36.w,
              height: 36.w,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(Icons.add_rounded, color: Colors.white, size: 20.sp),
            ),
          ),
          SizedBox(width: 8.w),
        ],
      ),
      body: Column(
        children: [
          // Filter chips
          Container(
            color: AppColors.surface,
            padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.base.w, vertical: 10.h),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FilterChip(
                      label: 'All',
                      isSelected: _filter == null,
                      onTap: () => setState(() => _filter = null)),
                  SizedBox(width: 8.w),
                  _FilterChip(
                      label: 'Active',
                      isSelected: _filter == GoalStatus.active,
                      onTap: () =>
                          setState(() => _filter = GoalStatus.active)),
                  SizedBox(width: 8.w),
                  _FilterChip(
                      label: 'Locked',
                      isSelected: _filter == GoalStatus.locked,
                      onTap: () =>
                          setState(() => _filter = GoalStatus.locked)),
                  SizedBox(width: 8.w),
                  _FilterChip(
                      label: 'Matured',
                      isSelected: _filter == GoalStatus.matured,
                      onTap: () =>
                          setState(() => _filter = GoalStatus.matured)),
                ],
              ),
            ),
          ),

          // Summary row
          Container(
            margin: EdgeInsets.all(AppSpacing.screenPadding.r),
            padding: EdgeInsets.all(AppSpacing.base.r),
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatItem(
                    label: 'Total Saved',
                    value: AppFormatters.currency(DummyData.totalSaved),
                    textColor: Colors.white),
                Container(width: 1, height: 40.h, color: Colors.white30),
                _StatItem(
                    label: 'Goals',
                    value: '${DummyData.goals.length}',
                    textColor: Colors.white),
                Container(width: 1, height: 40.h, color: Colors.white30),
                _StatItem(
                    label: 'Completed',
                    value:
                        '${DummyData.goals.where((g) => g.isCompleted).length}',
                    textColor: Colors.white),
              ],
            ),
          ).animate().slideY(begin: 0.2, duration: 400.ms).fadeIn(),

          // Goals list
          Expanded(
            child: _filteredGoals.isEmpty
                ? _EmptyGoals(onCreateGoal: () => context.push(AppRoutes.createGoal))
                : ListView.separated(
                    padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.screenPadding.w),
                    itemCount: _filteredGoals.length,
                    separatorBuilder: (_, __) => SizedBox(height: AppSpacing.itemGap.h),
                    itemBuilder: (context, i) => GoalCard(
                      goal: _filteredGoals[i],
                      onTap: () => context.push(AppRoutes.goalDetails,
                          extra: _filteredGoals[i].id),
                    ).animate().slideX(begin: 0.1, duration: 300.ms, delay: Duration(milliseconds: 50 * i)).fadeIn(delay: Duration(milliseconds: 50 * i)),
                  ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip(
      {required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusRound.r),
          border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.border),
        ),
        child: Text(
          label,
          style: AppTextStyles.labelMedium.copyWith(
            color: isSelected ? Colors.white : AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final Color textColor;

  const _StatItem(
      {required this.label, required this.value, required this.textColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: AppTextStyles.amountSmall.copyWith(color: textColor),
        ),
        SizedBox(height: 2.h),
        Text(
          label,
          style:
              AppTextStyles.labelSmall.copyWith(color: textColor.withOpacity(0.8)),
        ),
      ],
    );
  }
}

class _EmptyGoals extends StatelessWidget {
  final VoidCallback onCreateGoal;
  const _EmptyGoals({required this.onCreateGoal});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('🎯', style: TextStyle(fontSize: 64.sp)),
          SizedBox(height: AppSpacing.base.h),
          Text('No Goals Yet', style: AppTextStyles.headlineSmall),
          SizedBox(height: 8.h),
          Text(
            'Create your first savings goal\nand start your journey!',
            style: AppTextStyles.bodyMedium,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppSpacing.xl.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.w),
            child: AppPrimaryButton(
                label: 'Create Goal', onPressed: onCreateGoal),
          ),
        ],
      ),
    );
  }
}
