// lib/features/analytics/analytics_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/utils/formatters.dart';
import '../../dummy_data/dummy_data.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  String _period = 'Monthly';
  int _touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        title: Text(AppStrings.analytics, style: AppTextStyles.headlineSmall),
        actions: [
          // Period picker
          Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: Row(
              children: ['Weekly', 'Monthly', 'Yearly'].map((p) {
                final isSelected = _period == p;
                return GestureDetector(
                  onTap: () => setState(() => _period = p),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    margin: EdgeInsets.only(left: 4.w),
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : Colors.transparent,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusRound.r),
                    ),
                    child: Text(
                      p,
                      style: AppTextStyles.labelSmall.copyWith(
                        color: isSelected ? Colors.white : AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.screenPadding.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Total savings hero
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(AppSpacing.xl.r),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppStrings.totalSavings,
                      style: AppTextStyles.bodySmall.copyWith(color: Colors.white70)),
                  SizedBox(height: 6.h),
                  Text(
                    AppFormatters.currency(DummyData.totalSaved),
                    style: AppTextStyles.amountHero,
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    children: [
                      Icon(Icons.trending_up_rounded,
                          color: AppColors.success, size: 16.sp),
                      SizedBox(width: 6.w),
                      Text('+12.4% vs last month',
                          style: AppTextStyles.bodySmall
                              .copyWith(color: Colors.white)),
                    ],
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.2).fadeIn(),

            SizedBox(height: AppSpacing.xl.h),

            // Savings trend chart
            Container(
              padding: EdgeInsets.all(AppSpacing.base.r),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
                boxShadow: [
                  BoxShadow(
                      color: AppColors.shadowColor.withOpacity(0.06),
                      blurRadius: 8),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppStrings.savingsOverview,
                      style: AppTextStyles.headlineSmall),
                  SizedBox(height: AppSpacing.base.h),
                  SizedBox(
                    height: 200.h,
                    child: LineChart(
                      LineChartData(
                        gridData: FlGridData(
                          show: true,
                          drawVerticalLine: false,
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
                                if (i % 3 != 0) return const SizedBox();
                                return Text(
                                  DummyData.months[i.clamp(0, 11)].substring(0, 3),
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
                              DummyData.monthlySavings.length,
                              (i) => FlSpot(i.toDouble(), DummyData.monthlySavings[i]),
                            ),
                            isCurved: true,
                            curveSmoothness: 0.4,
                            color: AppColors.primary,
                            barWidth: 2.5,
                            isStrokeCapRound: true,
                            dotData: FlDotData(
                              show: true,
                              getDotPainter: (s, p, b, i) => FlDotCirclePainter(
                                radius: 3,
                                color: AppColors.primary,
                                strokeWidth: 2,
                                strokeColor: Colors.white,
                              ),
                            ),
                            belowBarData: BarAreaData(
                              show: true,
                              gradient: LinearGradient(
                                colors: [
                                  AppColors.primary.withOpacity(0.25),
                                  AppColors.primary.withOpacity(0.0),
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.2, delay: 100.ms).fadeIn(delay: 100.ms),

            SizedBox(height: AppSpacing.xl.h),

            // Goal completion pie chart
            Container(
              padding: EdgeInsets.all(AppSpacing.base.r),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
                boxShadow: [
                  BoxShadow(
                      color: AppColors.shadowColor.withOpacity(0.06),
                      blurRadius: 8),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppStrings.goalCompletion,
                      style: AppTextStyles.headlineSmall),
                  SizedBox(height: AppSpacing.base.h),
                  Row(
                    children: [
                      // Pie chart
                      SizedBox(
                        width: 140.w,
                        height: 140.w,
                        child: PieChart(
                          PieChartData(
                            pieTouchData: PieTouchData(
                              touchCallback: (e, r) => setState(() {
                                _touchedIndex =
                                    r?.touchedSection?.touchedSectionIndex ??
                                        -1;
                              }),
                            ),
                            sections: DummyData.goalCompletion.entries
                                .toList()
                                .asMap()
                                .entries
                                .map((entry) {
                              final i = entry.key;
                              final g = entry.value;
                              final isTouched = _touchedIndex == i;
                              return PieChartSectionData(
                                value: g.value,
                                color: AppColors.chartColors[
                                    i % AppColors.chartColors.length],
                                radius: isTouched ? 55.w : 48.w,
                                title: '${g.value.toInt()}%',
                                titleStyle: AppTextStyles.labelSmall
                                    .copyWith(color: Colors.white),
                              );
                            }).toList(),
                            sectionsSpace: 2,
                            centerSpaceRadius: 30.w,
                          ),
                        ),
                      ),
                      SizedBox(width: AppSpacing.base.w),
                      // Legend
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: DummyData.goalCompletion.entries
                              .toList()
                              .asMap()
                              .entries
                              .map((entry) {
                            final i = entry.key;
                            final g = entry.value;
                            return Padding(
                              padding: EdgeInsets.only(bottom: 6.h),
                              child: Row(
                                children: [
                                  Container(
                                    width: 10.w,
                                    height: 10.w,
                                    decoration: BoxDecoration(
                                      color: AppColors.chartColors[
                                          i % AppColors.chartColors.length],
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  SizedBox(width: 8.w),
                                  Expanded(
                                    child: Text(g.key,
                                        style: AppTextStyles.bodySmall
                                            .copyWith(
                                                color: AppColors.textPrimary),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis),
                                  ),
                                  Text('${g.value.toInt()}%',
                                      style: AppTextStyles.labelMedium
                                          .copyWith(
                                              fontWeight: FontWeight.w600)),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.2, delay: 200.ms).fadeIn(delay: 200.ms),

            SizedBox(height: AppSpacing.xl.h),

            // Stats grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 12.h,
              crossAxisSpacing: 12.w,
              childAspectRatio: 1.6,
              children: [
                _AnalyticsStatCard(
                  label: 'Avg Monthly Save',
                  value: AppFormatters.currency(
                      DummyData.monthlySavings.reduce((a, b) => a + b) /
                          DummyData.monthlySavings.length),
                  icon: Icons.trending_up_rounded,
                  color: AppColors.primary,
                ),
                _AnalyticsStatCard(
                  label: 'Total Deposits',
                  value: '${DummyData.transactions.where((t) => t.isCredit).length}',
                  icon: Icons.arrow_downward_rounded,
                  color: AppColors.success,
                ),
                _AnalyticsStatCard(
                  label: 'Best Month',
                  value: AppFormatters.currency(
                      DummyData.monthlySavings
                          .reduce((a, b) => a > b ? a : b)),
                  icon: Icons.star_rounded,
                  color: AppColors.accent,
                ),
                _AnalyticsStatCard(
                  label: 'Goals Active',
                  value: '${DummyData.goals.where((g) => g.status.name == 'active').length}',
                  icon: Icons.track_changes_rounded,
                  color: const Color(0xFF8B5CF6),
                ),
              ],
            ).animate().slideY(begin: 0.2, delay: 300.ms).fadeIn(delay: 300.ms),

            SizedBox(height: AppSpacing.xxl.h),
          ],
        ),
      ),
    );
  }
}

class _AnalyticsStatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _AnalyticsStatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.base.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
        boxShadow: [
          BoxShadow(
              color: AppColors.shadowColor.withOpacity(0.06), blurRadius: 8),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value,
                  style: AppTextStyles.amountSmall.copyWith(fontSize: 14.sp),
                  maxLines: 1),
              Text(label, style: AppTextStyles.caption),
            ],
          ),
        ],
      ),
    );
  }
}
