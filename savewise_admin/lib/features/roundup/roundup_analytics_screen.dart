// lib/features/roundup/roundup_analytics_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/formatters.dart';

class RoundUpAnalyticsScreen extends StatelessWidget {
  const RoundUpAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock top contributors
    final List<Map<String, dynamic>> contributors = [
      {'name': 'Karnia Setema', 'saved': 63.50},
      {'name': 'Northe Giemar', 'saved': 55.20},
      {'name': 'Neha Nangan', 'saved': 42.00},
      {'name': 'Nitin Name', 'saved': 35.00},
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.screenPadding.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Analytics metrics row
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
                  _buildMetricItem('Total Collection', '₹18,530.00'),
                  Container(width: 1, height: 40.h, color: AppColors.border),
                  _buildMetricItem('Daily Avg', '₹617.66'),
                ],
              ),
            ).animate().slideY(begin: 0.1).fadeIn(),

            SizedBox(height: AppSpacing.lg.h),

            // Collection chart
            Container(
              height: 200.h,
              padding: EdgeInsets.all(AppSpacing.base.r),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Round-Up Trend', style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.bold)),
                  SizedBox(height: 16.h),
                  Expanded(
                    child: LineChart(
                      LineChartData(
                        gridData: const FlGridData(show: false),
                        titlesData: const FlTitlesData(show: false),
                        borderData: FlBorderData(show: false),
                        lineBarsData: [
                          LineChartBarData(
                            spots: const [
                              FlSpot(0, 1.2),
                              FlSpot(1, 2.5),
                              FlSpot(2, 2.0),
                              FlSpot(3, 3.8),
                              FlSpot(4, 4.2),
                              FlSpot(5, 5.0),
                            ],
                            isCurved: true,
                            color: AppColors.primaryBlue,
                            barWidth: 3,
                            dotData: const FlDotData(show: false),
                            belowBarData: BarAreaData(
                              show: true,
                              color: AppColors.primaryBlue.withOpacity(0.1),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1, delay: 100.ms).fadeIn(),

            SizedBox(height: AppSpacing.lg.h),

            // Contributors List
            Text('Top Contributors', style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold)),
            SizedBox(height: AppSpacing.sm.h),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: contributors.length,
              itemBuilder: (context, index) {
                final c = contributors[index];
                return Container(
                  margin: EdgeInsets.only(bottom: 8.h),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm.r),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: ListTile(
                    leading: Container(
                      width: 36.w,
                      height: 36.w,
                      decoration: const BoxDecoration(
                        color: AppColors.background,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          c['name'].split(' ').map((e) => e[0]).join(''),
                          style: AppTextStyles.titleSmall.copyWith(color: AppColors.primaryTeal),
                        ),
                      ),
                    ),
                    title: Text(c['name'] as String, style: AppTextStyles.titleSmall),
                    trailing: Text(
                      '+${AppFormatters.currency(c['saved'] as double)}',
                      style: AppTextStyles.titleSmall.copyWith(color: AppColors.success, fontWeight: FontWeight.bold),
                    ),
                  ),
                ).animate().fadeIn(delay: Duration(milliseconds: 50 * index));
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricItem(String label, String value) {
    return Column(
      children: [
        Text(label, style: AppTextStyles.caption),
        SizedBox(height: 4.h),
        Text(value, style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
