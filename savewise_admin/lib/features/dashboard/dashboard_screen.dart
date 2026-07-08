// lib/features/dashboard/dashboard_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/widgets/stat_card.dart';
import '../../../dummy_data/admin_dummy_data.dart';
import '../../../core/utils/formatters.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = AdminDummyData.summaryStats;

    return SingleChildScrollView(
      padding: EdgeInsets.all(AppSpacing.screenPadding.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Welcome Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome Back, Rohit 👋',
                    style: AppTextStyles.headlineMedium.copyWith(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Here is your operations overview for today.',
                    style: AppTextStyles.bodySmall,
                  ),
                ],
              ),
            ],
          ).animate().fadeIn(duration: 400.ms),

          SizedBox(height: AppSpacing.lg.h),

          // Stat Cards Grid (2 columns)
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12.h,
            crossAxisSpacing: 12.w,
            childAspectRatio: 1.22,
            children: [
              StatCard(
                title: 'Total Users',
                value: '${stats['totalUsers']}',
                icon: Icons.people_rounded,
                iconColor: AppColors.primaryBlue,
                iconBgColor: AppColors.primaryBlue.withOpacity(0.1),
                trendLabel: '+12% from last week',
                isPositiveTrend: true,
              ),
              StatCard(
                title: 'Today\'s Regs',
                value: '${stats['todayRegistrations']}',
                icon: Icons.person_add_rounded,
                iconColor: AppColors.success,
                iconBgColor: AppColors.success.withOpacity(0.1),
                trendLabel: '+3% from yesterday',
                isPositiveTrend: true,
              ),
              StatCard(
                title: 'Total Savings',
                value: AppFormatters.currency(stats['totalSavings']),
                icon: Icons.savings_rounded,
                iconColor: AppColors.primaryTeal,
                iconBgColor: AppColors.primaryTeal.withOpacity(0.1),
                trendLabel: '+8% this month',
                isPositiveTrend: true,
              ),
              StatCard(
                title: 'Locked Savings',
                value: AppFormatters.currency(stats['lockedSavings']),
                icon: Icons.lock_rounded,
                iconColor: AppColors.roleSuperAdmin,
                iconBgColor: AppColors.roleSuperAdmin.withOpacity(0.1),
                trendLabel: '-2% early unlock',
                isPositiveTrend: false,
              ),
              StatCard(
                title: 'Today\'s Deposits',
                value: AppFormatters.currency(stats['todayDeposits']),
                icon: Icons.input_rounded,
                iconColor: AppColors.success,
                iconBgColor: AppColors.success.withOpacity(0.1),
                trendLabel: '+24% from avg',
                isPositiveTrend: true,
              ),
              StatCard(
                title: 'Pending KYC',
                value: '${stats['pendingKyc']}',
                icon: Icons.verified_user_rounded,
                iconColor: AppColors.warning,
                iconBgColor: AppColors.warning.withOpacity(0.1),
                trendLabel: 'Needs Verification',
                isPositiveTrend: false,
              ),
            ],
          ).animate().slideY(begin: 0.1, delay: 100.ms).fadeIn(delay: 100.ms),

          SizedBox(height: AppSpacing.lg.h),

          // Quick Actions Block
          Text(
            'Quick Actions',
            style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: AppSpacing.sm.h),
          Row(
            children: [
              _buildQuickAction(
                context,
                title: 'Approve KYC',
                icon: Icons.verified_rounded,
                color: AppColors.success,
                route: AppRoutes.kyc,
              ),
              SizedBox(width: 8.w),
              _buildQuickAction(
                context,
                title: 'Review Withdraws',
                icon: Icons.money_off_csred_rounded,
                color: AppColors.error,
                route: AppRoutes.withdrawals,
              ),
              SizedBox(width: 8.w),
              _buildQuickAction(
                context,
                title: 'Send Notification',
                icon: Icons.send_rounded,
                color: AppColors.primaryBlue,
                route: AppRoutes.notifications,
              ),
              SizedBox(width: 8.w),
              _buildQuickAction(
                context,
                title: 'Support Tickets',
                icon: Icons.support_agent_rounded,
                color: AppColors.warning,
                route: AppRoutes.support,
              ),
            ],
          ).animate().slideY(begin: 0.1, delay: 200.ms).fadeIn(delay: 200.ms),

          SizedBox(height: AppSpacing.lg.h),

          // Charts Section: Savings Trend & User Growth
          Row(
            children: [
              Expanded(
                child: _buildChartContainer(
                  title: 'Savings Trend',
                  child: LineChart(
                    LineChartData(
                      gridData: const FlGridData(show: false),
                      titlesData: const FlTitlesData(show: false),
                      borderData: FlBorderData(show: false),
                      lineBarsData: [
                        LineChartBarData(
                          spots: const [
                            FlSpot(0, 3),
                            FlSpot(1, 4),
                            FlSpot(2, 3.5),
                            FlSpot(3, 5),
                            FlSpot(4, 4.8),
                            FlSpot(5, 6),
                          ],
                          isCurved: true,
                          color: AppColors.primaryTeal,
                          barWidth: 3,
                          dotData: const FlDotData(show: false),
                          belowBarData: BarAreaData(
                            show: true,
                            color: AppColors.primaryTeal.withOpacity(0.1),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _buildChartContainer(
                  title: 'User Growth',
                  child: BarChart(
                    BarChartData(
                      gridData: const FlGridData(show: false),
                      titlesData: const FlTitlesData(show: false),
                      borderData: FlBorderData(show: false),
                      barGroups: [
                        BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 5, color: AppColors.primaryBlue, width: 8.w)]),
                        BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 8, color: AppColors.primaryBlue, width: 8.w)]),
                        BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 6, color: AppColors.primaryBlue, width: 8.w)]),
                        BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 11, color: AppColors.primaryBlue, width: 8.w)]),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ).animate().slideY(begin: 0.1, delay: 300.ms).fadeIn(delay: 300.ms),

          SizedBox(height: AppSpacing.lg.h),

          // Recent Activity List
          Text(
            'Recent Activities',
            style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: AppSpacing.sm.h),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: AdminDummyData.recentActivities.length,
            itemBuilder: (context, index) {
              final activity = AdminDummyData.recentActivities[index];
              return Container(
                margin: EdgeInsets.only(bottom: 8.h),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm.r),
                  border: Border.all(color: AppColors.border, width: 1),
                ),
                child: ListTile(
                  leading: Container(
                    padding: EdgeInsets.all(8.r),
                    decoration: BoxDecoration(
                      color: AppColors.primaryBlue.withOpacity(0.08),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.flash_on_rounded, color: AppColors.primaryBlue, size: 16.sp),
                  ),
                  title: Text(activity['title'] ?? '', style: AppTextStyles.titleSmall),
                  subtitle: Text(activity['subtitle'] ?? '', style: AppTextStyles.caption),
                  trailing: Text(activity['time'] ?? '', style: AppTextStyles.caption.copyWith(fontSize: 10.sp)),
                ),
              );
            },
          ).animate().fadeIn(delay: 400.ms),
        ],
      ),
    );
  }

  Widget _buildQuickAction(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required String route,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: () => context.push(route),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 4.w),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
            border: Border.all(color: AppColors.border, width: 1),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowColor.withOpacity(0.02),
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 20.sp),
              ),
              SizedBox(height: 8.h),
              Text(
                title,
                style: AppTextStyles.caption.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 9.sp,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChartContainer({required String title, required Widget child}) {
    return Container(
      height: 180.h,
      padding: EdgeInsets.all(AppSpacing.md.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.bold)),
          SizedBox(height: 16.h),
          Expanded(child: child),
        ],
      ),
    );
  }
}
