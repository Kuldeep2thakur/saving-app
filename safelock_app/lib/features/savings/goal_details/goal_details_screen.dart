// lib/features/savings/goal_details/goal_details_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';

import '../../../core/constants/app_text_styles.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/widgets/goal_progress_ring.dart';
import '../../../core/widgets/transaction_tile.dart';
import '../../../dummy_data/dummy_data.dart';
import '../../../core/utils/formatters.dart';

class GoalDetailsScreen extends StatelessWidget {
  final String goalId;
  const GoalDetailsScreen({super.key, required this.goalId});

  @override
  Widget build(BuildContext context) {
    final goal = DummyData.goals.firstWhere((g) => g.id == goalId,
        orElse: () => DummyData.goals.first);
    final goalTransactions =
        DummyData.transactions.where((t) => t.goalId == goalId).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // Gradient header
          SliverAppBar(
            expandedHeight: 280.h,
            pinned: true,
            backgroundColor: goal.color,
            leading: IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: Container(
                width: 36.w,
                height: 36.w,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: const Icon(Icons.arrow_back_ios_new_rounded,
                    color: Colors.white, size: 16),
              ),
            ),
            actions: [
              if (!goal.isLocked)
                IconButton(
                  onPressed: () =>
                      context.push(AppRoutes.lockSavings, extra: goal.id),
                  icon: const Icon(Icons.lock_open_rounded,
                      color: Colors.white),
                ),
              PopupMenuButton<String>(
                color: AppColors.surface,
                onSelected: (v) {},
                icon:
                    const Icon(Icons.more_vert_rounded, color: Colors.white),
                itemBuilder: (_) => [
                  const PopupMenuItem(value: 'edit', child: Text('Edit Goal')),
                  const PopupMenuItem(
                      value: 'delete', child: Text('Delete Goal')),
                ],
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [goal.color, goal.color.withOpacity(0.7)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.screenPadding.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        SizedBox(height: 50.h),
                        Row(
                          children: [
                            // Left text
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(goal.emoji,
                                      style: TextStyle(fontSize: 36.sp)),
                                  SizedBox(height: 8.h),
                                  Text(
                                    goal.name,
                                    style: AppTextStyles.headlineLarge
                                        .copyWith(color: Colors.white),
                                  ),
                                  SizedBox(height: 4.h),
                                  Text(
                                    'Matures on ${AppFormatters.date(goal.withdrawalDate)}',
                                    style: AppTextStyles.bodySmall.copyWith(
                                        color: Colors.white70),
                                  ),
                                ],
                              ),
                            ),
                            // Progress ring
                            GoalProgressRing(
                              progress: goal.progress,
                              size: 110,
                              color: Colors.white,
                              strokeWidth: 10,
                              centerChild: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    AppFormatters.percent(goal.progress * 100),
                                    style: AppTextStyles.headlineSmall
                                        .copyWith(color: Colors.white),
                                  ),
                                  Text('of goal',
                                      style: AppTextStyles.caption
                                          .copyWith(color: Colors.white70)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: AppSpacing.base.h),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: EdgeInsets.all(AppSpacing.screenPadding.r),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Stats row
                _StatsRow(goal: goal).animate().slideY(begin: 0.2).fadeIn(),

                SizedBox(height: AppSpacing.xl.h),

                // Milestones
                _MilestonesCard(goal: goal)
                    .animate()
                    .slideY(begin: 0.2, delay: 100.ms)
                    .fadeIn(delay: 100.ms),

                SizedBox(height: AppSpacing.xl.h),

                // Transaction history for this goal
                if (goalTransactions.isNotEmpty) ...[
                  Text('Transaction History',
                      style: AppTextStyles.headlineSmall),
                  SizedBox(height: AppSpacing.md.h),
                  ...goalTransactions.map(
                    (t) => TransactionTile(
                        transaction: t, showGoalName: false),
                  ),
                ],

                SizedBox(height: AppSpacing.xxl.h),
              ]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        color: Colors.transparent,
        padding: EdgeInsets.only(
          left: 32.w,
          right: 32.w,
          top: 8.h,
          bottom: 16.h + MediaQuery.paddingOf(context).bottom,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildCircularButton(
              context: context,
              icon: Icons.arrow_downward_rounded,
              label: 'Deposit',
              color: AppColors.primary,
              gradient: AppColors.primaryGradient,
              onTap: () => context.push(AppRoutes.deposit, extra: goal.id),
            ),
            _buildCircularButton(
              context: context,
              icon: Icons.arrow_upward_rounded,
              label: 'Withdraw',
              color: AppColors.error,
              onTap: () {
                if (goal.isLocked ||
                    DateTime.now().isBefore(goal.withdrawalDate)) {
                  context.push(
                    AppRoutes.lockSavings,
                    extra: {
                      'goalId': goal.id,
                      'showLockedOnly': true,
                    },
                  );
                } else {
                  context.push(AppRoutes.withdraw, extra: goal.id);
                }
              },
            ),
          ],
        ).animate().slideY(begin: 0.4, delay: 200.ms).fadeIn(delay: 200.ms),
      ),
    );
  }

  Widget _buildCircularButton({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback? onTap,
    required Color color,
    Gradient? gradient,
    bool isEnabled = true,
  }) {
    return InkWell(
      onTap: isEnabled ? onTap : null,
      borderRadius: BorderRadius.circular(16.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 56.w,
              height: 56.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isEnabled
                    ? (gradient == null ? color : null)
                    : AppColors.border,
                gradient: isEnabled ? gradient : null,
                boxShadow: isEnabled
                    ? [
                        BoxShadow(
                          color: (gradient != null ? AppColors.primary : color).withOpacity(0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : null,
              ),
              child: Icon(
                icon,
                color: isEnabled ? Colors.white : AppColors.textTertiary,
                size: 24.sp,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              label,
              style: AppTextStyles.labelMedium.copyWith(
                color: isEnabled ? AppColors.textPrimary : AppColors.textTertiary,
                fontWeight: FontWeight.w600,
                fontSize: 12.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  final dynamic goal;
  const _StatsRow({required this.goal});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _StatCard(
          label: 'Saved',
          value: AppFormatters.currency(goal.savedAmount),
          icon: Icons.savings_outlined,
          color: AppColors.success,
        ),
        SizedBox(width: 12.w),
        _StatCard(
          label: 'Target',
          value: AppFormatters.currency(goal.targetAmount),
          icon: Icons.flag_outlined,
          color: AppColors.primary,
        ),
        SizedBox(width: 12.w),
        _StatCard(
          label: 'Days Left',
          value: '${goal.daysRemaining}',
          icon: Icons.timer_outlined,
          color: AppColors.accent,
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(AppSpacing.md.r),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowColor.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 32.w,
              height: 32.w,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Icon(icon, color: color, size: 16.sp),
            ),
            SizedBox(height: 8.h),
            Text(value,
                style: AppTextStyles.amountSmall, maxLines: 1),
            Text(label, style: AppTextStyles.caption),
          ],
        ),
      ),
    );
  }
}

class _MilestonesCard extends StatelessWidget {
  final dynamic goal;
  const _MilestonesCard({required this.goal});

  @override
  Widget build(BuildContext context) {
    final milestones = [
      {'pct': 25, 'amount': goal.targetAmount * 0.25},
      {'pct': 50, 'amount': goal.targetAmount * 0.50},
      {'pct': 75, 'amount': goal.targetAmount * 0.75},
      {'pct': 100, 'amount': goal.targetAmount},
    ];

    return Container(
      padding: EdgeInsets.all(AppSpacing.base.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Milestones', style: AppTextStyles.headlineSmall),
          SizedBox(height: AppSpacing.md.h),
          ...milestones.map((m) {
            final pct = m['pct'] as int;
            final amount = m['amount'] as double;
            final isReached = goal.savedAmount >= amount;
            return Padding(
              padding: EdgeInsets.only(bottom: 10.h),
              child: Row(
                children: [
                  Container(
                    width: 28.w,
                    height: 28.w,
                    decoration: BoxDecoration(
                      color: isReached
                          ? AppColors.successLight
                          : AppColors.surfaceVariant,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isReached
                          ? Icons.check_rounded
                          : Icons.circle_outlined,
                      size: 14.sp,
                      color: isReached
                          ? AppColors.success
                          : AppColors.textTertiary,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '$pct% — ${AppFormatters.currency(amount)}',
                          style: AppTextStyles.titleSmall.copyWith(
                            color: isReached
                                ? AppColors.textPrimary
                                : AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isReached)
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 8.w, vertical: 2.h),
                      decoration: BoxDecoration(
                        color: AppColors.successLight,
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusRound.r),
                      ),
                      child: Text('Reached',
                          style: AppTextStyles.caption.copyWith(
                              color: AppColors.success,
                              fontWeight: FontWeight.w600)),
                    ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
