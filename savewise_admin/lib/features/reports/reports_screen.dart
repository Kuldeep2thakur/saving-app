// lib/features/reports/reports_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  String _selectedReportType = 'Financial Overview';
  final List<String> _reportTypes = ['Financial Overview', 'KYC Compliance Audit', 'Transaction Logs Statement', 'User Growth Activity'];

  void _onExport(String format) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('📥 Exporting "$_selectedReportType" as $format... Download complete.'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.screenPadding.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Generate System Reports', style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold)),
            SizedBox(height: AppSpacing.sm.h),

            Container(
              padding: EdgeInsets.all(AppSpacing.base.r),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Report Category', style: AppTextStyles.titleSmall.copyWith(color: AppColors.textSecondary)),
                  SizedBox(height: 6.h),
                  DropdownButtonFormField<String>(
                    value: _selectedReportType,
                    dropdownColor: AppColors.surface,
                    style: AppTextStyles.bodyMedium,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: AppColors.background,
                      contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
                        borderSide: const BorderSide(color: AppColors.border),
                      ),
                    ),
                    items: _reportTypes.map((type) {
                      return DropdownMenuItem(value: type, child: Text(type));
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) setState(() => _selectedReportType = val);
                    },
                  ),

                  SizedBox(height: 16.h),

                  // Date range mock fields
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Start Date', style: AppTextStyles.caption),
                            SizedBox(height: 4.h),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                              decoration: BoxDecoration(
                                color: AppColors.background,
                                borderRadius: BorderRadius.circular(8.r),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('01 Jun 2026', style: AppTextStyles.bodySmall),
                                  Icon(Icons.calendar_today_rounded, size: 14.sp, color: AppColors.textTertiary),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('End Date', style: AppTextStyles.caption),
                            SizedBox(height: 4.h),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                              decoration: BoxDecoration(
                                color: AppColors.background,
                                borderRadius: BorderRadius.circular(8.r),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('30 Jun 2026', style: AppTextStyles.bodySmall),
                                  Icon(Icons.calendar_today_rounded, size: 14.sp, color: AppColors.textTertiary),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 24.h),

                  Text('Export Statement formats', style: AppTextStyles.titleSmall.copyWith(color: AppColors.textSecondary)),
                  SizedBox(height: 12.h),

                  // Export Options Row
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _onExport('CSV'),
                          icon: const Icon(Icons.table_chart_rounded, color: AppColors.primaryBlue),
                          label: Text('Export CSV', style: AppTextStyles.labelMedium.copyWith(color: AppColors.primaryBlue)),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: AppColors.primaryBlue),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _onExport('PDF'),
                          icon: const Icon(Icons.picture_as_pdf_rounded, color: AppColors.error),
                          label: Text('Export PDF', style: AppTextStyles.labelMedium.copyWith(color: AppColors.error)),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: AppColors.error),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1).fadeIn(),
          ],
        ),
      ),
    );
  }
}
