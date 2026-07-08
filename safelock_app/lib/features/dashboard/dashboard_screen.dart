// lib/features/dashboard/dashboard_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/routes/app_routes.dart';
import '../../core/widgets/savings_card.dart';
import '../../core/widgets/transaction_tile.dart';
import '../../dummy_data/dummy_data.dart';
import '../../core/utils/formatters.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          _buildAppBar(context),
          SliverPadding(
            padding: EdgeInsets.all(AppSpacing.screenPadding.r),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Total Savings Card
                TotalSavingsCard(
                  totalSaved: DummyData.totalSaved,
                  monthlyChange: 12700,
                  userName: 'Rohit',
                ).animate().slideY(begin: 0.2, duration: 400.ms).fadeIn(),

                SizedBox(height: AppSpacing.xl.h),

                // Quick Actions
                _QuickActions(),

                SizedBox(height: AppSpacing.xl.h),

                // Your Goals
                _SectionHeader(
                  title: AppStrings.yourGoals,
                  onSeeAll: () => context.go(AppRoutes.goals),
                ),
                SizedBox(height: AppSpacing.md.h),
                ...DummyData.goals.take(2).map(
                      (goal) => Padding(
                        padding: EdgeInsets.only(bottom: AppSpacing.itemGap.h),
                        child: GoalCard(
                          goal: goal,
                          onTap: () => context.push(AppRoutes.goalDetails,
                              extra: goal.id),
                        ),
                      ),
                    ),

                SizedBox(height: AppSpacing.xl.h),

                // Monthly Chart
                _MonthlySavingsChart(),

                SizedBox(height: AppSpacing.xl.h),

                // Recent Transactions
                _SectionHeader(
                  title: AppStrings.recentTransactions,
                  onSeeAll: () => context.push(AppRoutes.savingsHistory),
                ),
                SizedBox(height: AppSpacing.md.h),
                ...DummyData.transactions.take(3).map(
                      (t) => TransactionTile(transaction: t),
                    ),

                SizedBox(height: AppSpacing.xxl.h),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  SliverAppBar _buildAppBar(BuildContext context) {
    return SliverAppBar(
      floating: true,
      snap: true,
      backgroundColor: AppColors.surface,
      elevation: 0,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Hi, ${DummyData.currentUser.name.split(' ').first} 👋',
            style: AppTextStyles.headlineMedium,
          ),
          Text('Good Morning', style: AppTextStyles.bodySmall),
        ],
      ),
      actions: [
        Stack(
          children: [
            IconButton(
              onPressed: () => context.push(AppRoutes.notifications),
              icon: const Icon(Icons.notifications_outlined),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: Container(
                width: 8.w,
                height: 8.w,
                decoration: const BoxDecoration(
                  color: AppColors.error,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
        GestureDetector(
          onTap: () => context.go(AppRoutes.profile),
          child: Container(
            margin: EdgeInsets.only(right: 16.w),
            width: 38.w,
            height: 38.w,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                DummyData.currentUser.name[0],
                style: AppTextStyles.titleMedium
                    .copyWith(color: Colors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onSeeAll;

  const _SectionHeader({required this.title, this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTextStyles.headlineSmall),
        if (onSeeAll != null)
          TextButton(
            onPressed: onSeeAll,
            child: Text(
              AppStrings.seeAll,
              style: AppTextStyles.labelLarge
                  .copyWith(color: AppColors.primary),
            ),
          ),
      ],
    );
  }
}

class _QuickActions extends StatelessWidget {
  final List<Map<String, dynamic>> _actions = const [
    {
      'label': AppStrings.deposit,
      'icon': Icons.add_circle_outline_rounded,
      'color': AppColors.success,
      'route': AppRoutes.deposit,
    },
    {
      'label': AppStrings.withdraw,
      'icon': Icons.remove_circle_outline_rounded,
      'color': AppColors.error,
      'route': AppRoutes.withdraw,
    },
    {
      'label': 'Round-Up',
      'icon': Icons.rotate_right_rounded,
      'color': AppColors.primary,
      'route': AppRoutes.roundup,
    },
    {
      'label': AppStrings.history,
      'icon': Icons.history_rounded,
      'color': AppColors.accent,
      'route': AppRoutes.savingsHistory,
    },
  ];

  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.base.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: _actions
            .map((action) => _QuickActionItem(
                  label: action['label'] as String,
                  icon: action['icon'] as IconData,
                  color: action['color'] as Color,
                  onTap: () =>
                      context.push(action['route'] as String, extra: 'g001'),
                ))
            .toList(),
      ),
    );
  }
}

class _QuickActionItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionItem({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 52.w,
            height: 52.w,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24.sp),
          ),
          SizedBox(height: 6.h),
          Text(label, style: AppTextStyles.labelSmall),
        ],
      ),
    );
  }
}

class _MonthlySavingsChart extends StatelessWidget {
  const _MonthlySavingsChart();

  @override
  Widget build(BuildContext context) {
    final data = DummyData.monthlySavings;
    final months = DummyData.months;

    return Container(
      padding: EdgeInsets.all(AppSpacing.base.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppStrings.monthlySavings, style: AppTextStyles.headlineSmall),
          SizedBox(height: 4.h),
          Text(
            AppFormatters.currency(DummyData.totalSaved),
            style: AppTextStyles.amountMedium.copyWith(color: AppColors.primary),
          ),
          SizedBox(height: AppSpacing.base.h),
          SizedBox(
            height: 180.h,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 10000,
                  getDrawingHorizontalLine: (v) => FlLine(
                    color: AppColors.border.withOpacity(0.5),
                    strokeWidth: 1,
                  ),
                ),
                titlesData: FlTitlesData(
                  leftTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (v, m) {
                        final i = v.toInt();
                        if (i % 2 != 0) return const SizedBox();
                        return Text(
                          months[i.clamp(0, 11)].substring(0, 3),
                          style: AppTextStyles.caption,
                        );
                      },
                      interval: 1,
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: List.generate(
                      data.length,
                      (i) => FlSpot(i.toDouble(), data[i]),
                    ),
                    isCurved: true,
                    curveSmoothness: 0.4,
                    color: AppColors.primary,
                    barWidth: 2.5,
                    isStrokeCapRound: true,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        colors: [
                          AppColors.primary.withOpacity(0.2),
                          AppColors.primary.withOpacity(0.0),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                ],
                lineTouchData: LineTouchData(
                  touchTooltipData: LineTouchTooltipData(
                    getTooltipColor: (_) => AppColors.primary,
                    getTooltipItems: (spots) => spots
                        .map((s) => LineTooltipItem(
                              AppFormatters.currency(s.y),
                              AppTextStyles.caption
                                  .copyWith(color: Colors.white),
                            ))
                        .toList(),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
