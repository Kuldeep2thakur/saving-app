// lib/features/savings/history/savings_history_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../../../core/widgets/transaction_tile.dart';
import '../../../dummy_data/dummy_data.dart';
import '../../../models/transaction_model.dart';
import '../../../core/utils/formatters.dart';

class SavingsHistoryScreen extends StatefulWidget {
  const SavingsHistoryScreen({super.key});

  @override
  State<SavingsHistoryScreen> createState() => _SavingsHistoryScreenState();
}

class _SavingsHistoryScreenState extends State<SavingsHistoryScreen> {
  TransactionType? _filter;

  List<TransactionModel> get _filtered {
    if (_filter == null) return DummyData.transactions;
    return DummyData.transactions.where((t) => t.type == _filter).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppCustomAppBar(
        title: AppStrings.transactionHistory,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.tune_rounded),
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter chips
          Container(
            color: AppColors.surface,
            padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.base.w, vertical: 10.h),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildChip('All', null),
                  SizedBox(width: 8.w),
                  _buildChip('Deposits', TransactionType.deposit),
                  SizedBox(width: 8.w),
                  _buildChip('Withdrawals', TransactionType.withdrawal),
                  SizedBox(width: 8.w),
                  _buildChip('Round-Up', TransactionType.roundup),
                  SizedBox(width: 8.w),
                  _buildChip('Interest', TransactionType.interest),
                ],
              ),
            ),
          ),

          // Summary
          Container(
            margin: EdgeInsets.all(AppSpacing.screenPadding.r),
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
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _SummaryItem(
                  label: 'Total In',
                  value: AppFormatters.currency(
                    DummyData.transactions
                        .where((t) => t.isCredit)
                        .fold(0.0, (s, t) => s + t.amount),
                  ),
                  color: AppColors.success,
                  icon: Icons.arrow_downward_rounded,
                ),
                Container(width: 1, height: 40.h, color: AppColors.divider),
                _SummaryItem(
                  label: 'Total Out',
                  value: AppFormatters.currency(
                    DummyData.transactions
                        .where((t) => !t.isCredit)
                        .fold(0.0, (s, t) => s + t.amount),
                  ),
                  color: AppColors.error,
                  icon: Icons.arrow_upward_rounded,
                ),
                Container(width: 1, height: 40.h, color: AppColors.divider),
                _SummaryItem(
                  label: 'Txns',
                  value: '${DummyData.transactions.length}',
                  color: AppColors.primary,
                  icon: Icons.receipt_long_outlined,
                ),
              ],
            ),
          ).animate().fadeIn(),

          // List
          Expanded(
            child: _filtered.isEmpty
                ? Center(
                    child: Text(AppStrings.noData,
                        style: AppTextStyles.bodyMedium))
                : ListView.builder(
                    padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.screenPadding.w),
                    itemCount: _filtered.length,
                    itemBuilder: (context, i) => TransactionTile(
                      transaction: _filtered[i],
                    ).animate().slideX(
                        begin: 0.1,
                        duration: 300.ms,
                        delay: Duration(milliseconds: 40 * i)),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String label, TransactionType? type) {
    final isSelected = _filter == type;
    return GestureDetector(
      onTap: () => setState(() => _filter = type),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusRound.r),
          border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.border),
        ),
        child: Text(
          label,
          style: AppTextStyles.labelMedium.copyWith(
            color: isSelected ? Colors.white : AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  const _SummaryItem({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 16.sp),
        SizedBox(height: 4.h),
        Text(value,
            style: AppTextStyles.amountSmall.copyWith(
                color: color, fontSize: 13.sp)),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }
}
