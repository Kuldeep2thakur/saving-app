// lib/features/transactions/transactions_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/routes/app_routes.dart';
import '../../../dummy_data/admin_dummy_data.dart';
import '../../../core/utils/formatters.dart';
import '../../../models/transaction_model.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  TransactionType? _selectedTypeFilter;
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    // Filter logic
    final filteredTransactions = AdminDummyData.transactions.where((tx) {
      final matchesSearch = tx.userName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          tx.id.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesType = _selectedTypeFilter == null || tx.type == _selectedTypeFilter;
      return matchesSearch && matchesType;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Filter & Search bar
          Container(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding.w, vertical: 12.h),
            decoration: const BoxDecoration(
              color: AppColors.surface,
              border: Border(bottom: BorderSide(color: AppColors.border, width: 1)),
            ),
            child: Column(
              children: [
                TextField(
                  style: AppTextStyles.bodyMedium,
                  decoration: InputDecoration(
                    hintText: 'Search by User name or Transaction ID...',
                    hintStyle: AppTextStyles.caption,
                    prefixIcon: Icon(Icons.search_rounded, color: AppColors.textTertiary, size: 20.sp),
                    filled: true,
                    fillColor: AppColors.background,
                    contentPadding: EdgeInsets.symmetric(vertical: 10.h),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (val) => setState(() => _searchQuery = val),
                ),
                SizedBox(height: 8.h),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildTypeChip('All Transactions', null),
                      SizedBox(width: 6.w),
                      _buildTypeChip('Deposits', TransactionType.deposit),
                      SizedBox(width: 6.w),
                      _buildTypeChip('Withdrawals', TransactionType.withdrawal),
                      SizedBox(width: 6.w),
                      _buildTypeChip('Round-Ups', TransactionType.roundup),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Sub-Menu links for Quick navigation: Deposits list & Withdraw requests
          Container(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding.w, vertical: 8.h),
            color: AppColors.surfaceVariant,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton.icon(
                  onPressed: () => context.push(AppRoutes.deposits),
                  icon: const Icon(Icons.south_west_rounded, size: 16),
                  label: Text('Deposits Log', style: AppTextStyles.labelMedium),
                ),
                TextButton.icon(
                  onPressed: () => context.push(AppRoutes.withdrawals),
                  icon: const Icon(Icons.north_east_rounded, size: 16),
                  label: Text('Withdraw Requests', style: AppTextStyles.labelMedium.copyWith(color: AppColors.error)),
                ),
              ],
            ),
          ),

          // Transaction list
          Expanded(
            child: filteredTransactions.isEmpty
                ? Center(
                    child: Text('No transaction logs found.', style: AppTextStyles.bodyMedium),
                  )
                : ListView.builder(
                    padding: EdgeInsets.all(AppSpacing.screenPadding.r),
                    itemCount: filteredTransactions.length,
                    itemBuilder: (context, index) {
                      final tx = filteredTransactions[index];
                      return _buildTransactionCard(tx)
                          .animate()
                          .fadeIn(duration: 300.ms, delay: Duration(milliseconds: 40 * index));
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypeChip(String label, TransactionType? type) {
    final isSelected = _selectedTypeFilter == type;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => setState(() => _selectedTypeFilter = type),
      selectedColor: AppColors.primaryTeal.withOpacity(0.15),
      backgroundColor: AppColors.background,
      labelStyle: AppTextStyles.caption.copyWith(
        color: isSelected ? AppColors.primaryTeal : AppColors.textSecondary,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
    );
  }

  Widget _buildTransactionCard(TransactionModel tx) {
    final isCredit = tx.type == TransactionType.deposit || tx.type == TransactionType.interest || tx.type == TransactionType.roundup;

    Color statusColor;
    switch (tx.status) {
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
      margin: EdgeInsets.only(bottom: 10.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
        side: const BorderSide(color: AppColors.border),
      ),
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.md.r),
        child: Row(
          children: [
            // Transaction icon container
            Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: (isCredit ? AppColors.success : AppColors.error).withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isCredit ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded,
                color: isCredit ? AppColors.success : AppColors.error,
                size: 18.sp,
              ),
            ),
            SizedBox(width: 12.w),
            // User & payment description
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(tx.userName, style: AppTextStyles.titleMedium),
                  SizedBox(height: 2.h),
                  Text('${tx.paymentMethod} • ${AppFormatters.date(tx.date)}', style: AppTextStyles.caption),
                ],
              ),
            ),
            // Amount & status badge
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${isCredit ? "+" : "-"}${AppFormatters.currency(tx.amount)}',
                  style: AppTextStyles.titleMedium.copyWith(
                    color: isCredit ? AppColors.success : AppColors.error,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Text(
                    tx.status.name.toUpperCase(),
                    style: AppTextStyles.overline.copyWith(color: statusColor, fontSize: 8.sp),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
