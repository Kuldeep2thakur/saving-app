// lib/core/widgets/transaction_tile.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../constants/app_text_styles.dart';
import '../utils/formatters.dart';
import '../../models/transaction_model.dart';

class TransactionTile extends StatelessWidget {
  final TransactionModel transaction;
  final bool showGoalName;

  const TransactionTile({
    super.key,
    required this.transaction,
    this.showGoalName = true,
  });

  Color get _iconBgColor {
    switch (transaction.type) {
      case TransactionType.deposit:
        return AppColors.successLight;
      case TransactionType.withdrawal:
        return AppColors.errorLight;
      case TransactionType.roundup:
        return AppColors.primarySurface;
      case TransactionType.interest:
        return AppColors.accentLight;
      case TransactionType.transfer:
        return AppColors.primarySurface;
    }
  }

  Color get _iconColor {
    switch (transaction.type) {
      case TransactionType.deposit:
        return AppColors.success;
      case TransactionType.withdrawal:
        return AppColors.error;
      case TransactionType.roundup:
        return AppColors.primary;
      case TransactionType.interest:
        return AppColors.accent;
      case TransactionType.transfer:
        return AppColors.primary;
    }
  }

  IconData get _icon {
    switch (transaction.type) {
      case TransactionType.deposit:
        return Icons.arrow_downward_rounded;
      case TransactionType.withdrawal:
        return Icons.arrow_upward_rounded;
      case TransactionType.roundup:
        return Icons.rotate_right_rounded;
      case TransactionType.interest:
        return Icons.trending_up_rounded;
      case TransactionType.transfer:
        return Icons.swap_horiz_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.all(AppSpacing.cardPadding.r),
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
      child: Row(
        children: [
          Container(
            width: 44.w,
            height: 44.w,
            decoration: BoxDecoration(
              color: _iconBgColor,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
            ),
            child: Icon(_icon, color: _iconColor, size: 20.sp),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.typeLabel,
                  style: AppTextStyles.titleSmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 2.h),
                Text(
                  showGoalName ? transaction.goalName : AppFormatters.relativeDate(transaction.date),
                  style: AppTextStyles.bodySmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${transaction.isCredit ? '+' : '-'}${AppFormatters.currency(transaction.amount)}',
                style: AppTextStyles.titleSmall.copyWith(
                  color: transaction.isCredit ? AppColors.success : AppColors.error,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                AppFormatters.relativeDate(transaction.date),
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
