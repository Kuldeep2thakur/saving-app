// lib/features/deposits/deposits_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../dummy_data/admin_dummy_data.dart';
import '../../../core/utils/formatters.dart';
import '../../../models/transaction_model.dart';

class DepositsScreen extends StatelessWidget {
  const DepositsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Only display deposits
    final deposits = AdminDummyData.transactions
        .where((tx) => tx.type == TransactionType.deposit)
        .toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: deposits.isEmpty
          ? Center(child: Text('No deposit logs found.', style: AppTextStyles.bodyMedium))
          : ListView.builder(
              padding: EdgeInsets.all(AppSpacing.screenPadding.r),
              itemCount: deposits.length,
              itemBuilder: (context, index) {
                final deposit = deposits[index];
                Color statusColor;
                switch (deposit.status) {
                  case TransactionStatus.completed:
                    statusColor = AppColors.success;
                    break;
                  case TransactionStatus.pending:
                    statusColor = AppColors.warning;
                    break;
                  case TransactionStatus.failed:
                    statusColor = AppColors.error;
                    break;
                  case TransactionStatus.rejected:
                    statusColor = AppColors.error;
                    break;
                }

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
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              deposit.userName,
                              style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.bold),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                              decoration: BoxDecoration(
                                color: statusColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                              child: Text(
                                deposit.status.name.toUpperCase(),
                                style: AppTextStyles.overline.copyWith(color: statusColor, fontSize: 8.sp),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Deposit Amount', style: AppTextStyles.caption),
                                Text(
                                  AppFormatters.currency(deposit.amount),
                                  style: AppTextStyles.titleMedium.copyWith(
                                    color: AppColors.success,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text('Date & Time', style: AppTextStyles.caption),
                                Text(
                                  '${AppFormatters.date(deposit.date)} ${AppFormatters.time(deposit.date)}',
                                  style: AppTextStyles.bodySmall,
                                ),
                              ],
                            ),
                          ],
                        ),
                        const Divider(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Payment Method: ${deposit.paymentMethod}', style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary)),
                            Text('Ref ID: ${deposit.id}', style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ).animate().fadeIn(duration: 300.ms, delay: Duration(milliseconds: 50 * index));
              },
            ),
    );
  }
}
