// lib/features/analytics/analytics_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.screenPadding.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // User growth line chart
            _buildChartSection(
              title: 'System Growth (User Registrations)',
              chart: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: false),
                  titlesData: const FlTitlesData(show: false),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: const [
                        FlSpot(0, 100),
                        FlSpot(1, 250),
                        FlSpot(2, 450),
                        FlSpot(3, 800),
                        FlSpot(4, 1100),
                        FlSpot(5, 1393),
                      ],
                      isCurved: true,
                      color: AppColors.primaryBlue,
                      barWidth: 4,
                      dotData: const FlDotData(show: true),
                      belowBarData: BarAreaData(
                        show: true,
                        color: AppColors.primaryBlue.withOpacity(0.1),
                      ),
                    ),
                  ],
                ),
              ),
            ).animate().slideY(begin: 0.1).fadeIn(),

            SizedBox(height: AppSpacing.lg.h),

            // Performance Gauges Grid
            Text('Operational Thresholds', style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold)),
            SizedBox(height: AppSpacing.sm.h),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12.h,
              crossAxisSpacing: 12.w,
              childAspectRatio: 1.2,
              children: [
                _buildProgressGauge('Savings Growth', 0.83, AppColors.success),
                _buildProgressGauge('Revenue Threshold', 0.75, AppColors.primaryBlue),
                _buildProgressGauge('User Target', 0.70, AppColors.roleSuperAdmin),
                _buildProgressGauge('Goal Completion', 0.89, AppColors.primaryTeal),
              ],
            ).animate().slideY(begin: 0.1, delay: 100.ms).fadeIn(),

            SizedBox(height: AppSpacing.lg.h),

            // Category Distribution Pie Chart
            _buildChartSection(
              title: 'Asset Type Distribution',
              height: 220.h,
              chart: PieChart(
                PieChartData(
                  sections: [
                    PieChartSectionData(color: AppColors.primaryBlue, value: 40, title: 'Locked 40%', radius: 50.r, titleStyle: AppTextStyles.overline.copyWith(color: Colors.white)),
                    PieChartSectionData(color: AppColors.primaryTeal, value: 35, title: 'Savings 35%', radius: 50.r, titleStyle: AppTextStyles.overline.copyWith(color: Colors.white)),
                    PieChartSectionData(color: AppColors.warning, value: 15, title: 'RoundUp 15%', radius: 50.r, titleStyle: AppTextStyles.overline.copyWith(color: Colors.white)),
                    PieChartSectionData(color: AppColors.roleSuperAdmin, value: 10, title: 'Interest 10%', radius: 50.r, titleStyle: AppTextStyles.overline.copyWith(color: Colors.white)),
                  ],
                  centerSpaceRadius: 40.r,
                  sectionsSpace: 2,
                ),
              ),
            ).animate().fadeIn(delay: 200.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildChartSection({required String title, required Widget chart, double? height}) {
    return Container(
      height: height ?? 180.h,
      padding: EdgeInsets.all(AppSpacing.base.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.bold)),
          SizedBox(height: 16.h),
          Expanded(child: chart),
        ],
      ),
    );
  }

  Widget _buildProgressGauge(String label, double progress, Color color) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.md.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 60.w,
                  height: 60.w,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 6.r,
                    backgroundColor: AppColors.background,
                    valueColor: AlwaysStoppedAnimation(color),
                  ),
                ),
                Text('${(progress * 100).toInt()}%', style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          SizedBox(height: 8.h),
          Text(label, style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.bold, fontSize: 10.sp), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
