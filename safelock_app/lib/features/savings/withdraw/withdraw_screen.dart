// lib/features/savings/withdraw/withdraw_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../../../dummy_data/dummy_data.dart';
import '../../../core/utils/formatters.dart';

class WithdrawScreen extends StatefulWidget {
  final String goalId;
  const WithdrawScreen({super.key, required this.goalId});

  @override
  State<WithdrawScreen> createState() => _WithdrawScreenState();
}

class _WithdrawScreenState extends State<WithdrawScreen> {
  final _amountController = TextEditingController();
  int _selectedBank = 0;

  final _banks = const [
    _BankAccount(
        name: 'HDFC Bank',
        accountNo: '****4716',
        icon: '🏦'),
    _BankAccount(
        name: 'SBI Bank',
        accountNo: '****8923',
        icon: '🏛️'),
  ];

  late final goal = DummyData.goals.firstWhere((g) => g.id == widget.goalId);

  void _onWithdraw() {
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            '₹${_amountController.text} withdrawn successfully!'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppCustomAppBar(title: AppStrings.withdrawMoney),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: AppSpacing.xl.h),

            // Available balance
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(AppSpacing.xl.r),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl.r),
              ),
              child: Column(
                children: [
                  Text('Available Balance',
                      style: AppTextStyles.bodySmall
                          .copyWith(color: Colors.white70)),
                  SizedBox(height: 8.h),
                  Text(
                    AppFormatters.currency(goal.savedAmount),
                    style: AppTextStyles.amountLarge
                        .copyWith(color: Colors.white),
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(goal.emoji,
                          style: TextStyle(fontSize: 16.sp)),
                      SizedBox(width: 6.w),
                      Text(goal.name,
                          style: AppTextStyles.labelMedium
                              .copyWith(color: Colors.white70)),
                    ],
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.2).fadeIn(),

            SizedBox(height: AppSpacing.xl.h),

            // Amount input
            Text('Withdrawal Amount', style: AppTextStyles.titleMedium),
            SizedBox(height: AppSpacing.md.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
                border: Border.all(color: AppColors.primary, width: 1.5),
              ),
              child: Row(
                children: [
                  Text('₹',
                      style: AppTextStyles.amountMedium
                          .copyWith(color: AppColors.primary)),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: TextField(
                      controller: _amountController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      style: AppTextStyles.amountMedium,
                      decoration: const InputDecoration(
                        hintText: '0',
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => _amountController.text =
                        goal.savedAmount.toStringAsFixed(0),
                    child: Text('Max',
                        style: AppTextStyles.labelLarge
                            .copyWith(color: AppColors.primary)),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.2, delay: 100.ms).fadeIn(delay: 100.ms),

            SizedBox(height: AppSpacing.xl.h),

            // Bank accounts
            Text(AppStrings.bankAccount2, style: AppTextStyles.titleMedium),
            SizedBox(height: AppSpacing.md.h),

            ...List.generate(_banks.length, (i) {
              final bank = _banks[i];
              final isSelected = _selectedBank == i;
              return GestureDetector(
                onTap: () => setState(() => _selectedBank = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  margin: EdgeInsets.only(bottom: 10.h),
                  padding: EdgeInsets.all(AppSpacing.base.r),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius:
                        BorderRadius.circular(AppSpacing.radiusMd.r),
                    border: Border.all(
                        color: isSelected ? AppColors.primary : AppColors.border,
                        width: isSelected ? 1.5 : 1),
                  ),
                  child: Row(
                    children: [
                      Text(bank.icon, style: TextStyle(fontSize: 24.sp)),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(bank.name, style: AppTextStyles.titleSmall),
                            Text(bank.accountNo,
                                style: AppTextStyles.bodySmall),
                          ],
                        ),
                      ),
                      if (isSelected)
                        Icon(Icons.check_circle_rounded,
                            color: AppColors.primary, size: 20.sp),
                    ],
                  ),
                ).animate().slideX(begin: 0.1, delay: Duration(milliseconds: 100 * i)).fadeIn(delay: Duration(milliseconds: 100 * i)),
              );
            }),

            SizedBox(height: AppSpacing.sm.h),

            // Info note
            Container(
              padding: EdgeInsets.all(AppSpacing.md.r),
              decoration: BoxDecoration(
                color: AppColors.warningLight,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline_rounded,
                      color: AppColors.warning, size: 16.sp),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      'Withdrawal may take 1-3 business days to reflect in your bank account.',
                      style: AppTextStyles.bodySmall
                          .copyWith(color: AppColors.textPrimary),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: AppSpacing.xxl.h),

            AppPrimaryButton(
              label: AppStrings.withdrawNow,
              onPressed: _onWithdraw,
            ),

            SizedBox(height: AppSpacing.xl.h),
          ],
        ),
      ),
    );
  }
}

class _BankAccount {
  final String name;
  final String accountNo;
  final String icon;
  const _BankAccount(
      {required this.name, required this.accountNo, required this.icon});
}
