// lib/features/banks/linked_banks_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/formatters.dart';

class LinkedBanksScreen extends StatelessWidget {
  const LinkedBanksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock integrated banks
    final List<Map<String, dynamic>> mockBanks = [
      {'name': 'HDFC Bank Limited', 'icon': '🏦', 'connections': 482, 'totalSettled': 12450000.0, 'status': 'Connected'},
      {'name': 'State Bank of India', 'icon': '🏛️', 'connections': 391, 'totalSettled': 8450000.0, 'status': 'Connected'},
      {'name': 'ICICI Bank Limited', 'icon': '💳', 'connections': 214, 'totalSettled': 5340000.0, 'status': 'Connected'},
      {'name': 'Axis Bank Limited', 'icon': '💸', 'connections': 143, 'totalSettled': 3100000.0, 'status': 'Maintenance'},
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.screenPadding.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Bank metrics row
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
                  _buildMetric('Partner Banks', '4'),
                  Container(width: 1, height: 40.h, color: AppColors.border),
                  _buildMetric('Total Linked users', '1,230'),
                ],
              ),
            ).animate().slideY(begin: 0.1).fadeIn(),

            SizedBox(height: AppSpacing.lg.h),

            Text('Integrated Gateways', style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold)),
            SizedBox(height: AppSpacing.sm.h),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: mockBanks.length,
              itemBuilder: (context, index) {
                final bank = mockBanks[index];
                final isConnected = bank['status'] == 'Connected';
                return Card(
                  margin: EdgeInsets.only(bottom: 12.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
                    side: const BorderSide(color: AppColors.border),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(AppSpacing.base.r),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Text(bank['icon'] as String, style: TextStyle(fontSize: 24.sp)),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(bank['name'] as String, style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.bold)),
                                  Text('${bank['connections']} active linkages', style: AppTextStyles.caption),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                              decoration: BoxDecoration(
                                color: isConnected ? AppColors.successLight : AppColors.warningLight,
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                              child: Text(
                                bank['status'].toString().toUpperCase(),
                                style: AppTextStyles.overline.copyWith(
                                  color: isConnected ? AppColors.success : AppColors.warning,
                                  fontSize: 8.sp,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Volume Transacted', style: AppTextStyles.caption),
                            Text(
                              AppFormatters.currency(bank['totalSettled'] as double),
                              style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.bold),
                            ),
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

  Widget _buildMetric(String label, String value) {
    return Column(
      children: [
        Text(label, style: AppTextStyles.caption),
        SizedBox(height: 4.h),
        Text(value, style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
