// lib/features/savings/deposit/deposit_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../../../dummy_data/dummy_data.dart';

class DepositScreen extends StatefulWidget {
  final String goalId;
  const DepositScreen({super.key, required this.goalId});

  @override
  State<DepositScreen> createState() => _DepositScreenState();
}

class _DepositScreenState extends State<DepositScreen> {
  final _amountController = TextEditingController();
  int _selectedMethod = 0;
  int? _quickAmount;

  final _methods = const [
    _PaymentMethod(
        label: AppStrings.upiApp,
        icon: Icons.smartphone_rounded,
        subtitle: 'GPay, PhonePe, Paytm'),
    _PaymentMethod(
        label: AppStrings.bankTransfer,
        icon: Icons.account_balance_rounded,
        subtitle: 'NEFT / IMPS / RTGS'),
    _PaymentMethod(
        label: AppStrings.creditDebitCard,
        icon: Icons.credit_card_rounded,
        subtitle: 'Visa, Mastercard, RuPay'),
    _PaymentMethod(
        label: AppStrings.aemBond,
        icon: Icons.trending_up_rounded,
        subtitle: 'High-yield savings'),
  ];

  final _quickAmounts = [1000, 2000, 5000, 10000];

  late final goal =
      DummyData.goals.firstWhere((g) => g.id == widget.goalId);

  void _onPay() {
    final amount = double.tryParse(_amountController.text) ?? 0;
    if (amount <= 0) return;
    context.pushReplacement(AppRoutes.paymentSuccess, extra: {
      'amount': amount,
      'goalName': goal.name,
      'txnId': 'TXN${DateTime.now().millisecondsSinceEpoch}',
    });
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
      appBar: const AppCustomAppBar(title: AppStrings.depositMoney),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: AppSpacing.xl.h),

            // Goal info banner
            Container(
              padding: EdgeInsets.all(AppSpacing.base.r),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
              ),
              child: Row(
                children: [
                  Text(goal.emoji, style: TextStyle(fontSize: 28.sp)),
                  SizedBox(width: 12.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(goal.name,
                          style: AppTextStyles.titleMedium
                              .copyWith(color: Colors.white)),
                      Text(
                        'Current: ₹${goal.savedAmount.toStringAsFixed(0)} / ₹${goal.targetAmount.toStringAsFixed(0)}',
                        style: AppTextStyles.bodySmall
                            .copyWith(color: Colors.white70),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.2).fadeIn(),

            SizedBox(height: AppSpacing.xl.h),

            // Amount input
            Text(AppStrings.enterAmount, style: AppTextStyles.titleMedium),
            SizedBox(height: AppSpacing.md.h),
            Container(
              padding: EdgeInsets.symmetric(
                  horizontal: 16.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
                border: Border.all(color: AppColors.primary, width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.1),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Text('₹', style: AppTextStyles.amountLarge.copyWith(color: AppColors.primary)),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: TextField(
                      controller: _amountController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      style: AppTextStyles.amountLarge,
                      onChanged: (v) => setState(() => _quickAmount = null),
                      decoration: InputDecoration(
                        hintText: '0',
                        hintStyle: AppTextStyles.amountLarge
                            .copyWith(color: AppColors.textTertiary),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.2, delay: 100.ms).fadeIn(delay: 100.ms),

            SizedBox(height: AppSpacing.md.h),

            // Quick amounts
            Row(
              children: _quickAmounts.map((amount) {
                final isSelected = _quickAmount == amount;
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: amount != _quickAmounts.last ? 8.w : 0),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _quickAmount = amount;
                          _amountController.text = amount.toString();
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        padding: EdgeInsets.symmetric(vertical: 8.h),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.surface,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusSm.r),
                          border: Border.all(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.border),
                        ),
                        child: Center(
                          child: Text(
                            '₹${amount >= 1000 ? '${amount ~/ 1000}K' : amount}',
                            style: AppTextStyles.labelMedium.copyWith(
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            SizedBox(height: AppSpacing.xl.h),

            // Payment method
            Text(AppStrings.selectPaymentMethod,
                style: AppTextStyles.titleMedium),
            SizedBox(height: AppSpacing.md.h),

            ...List.generate(_methods.length, (i) {
              final method = _methods[i];
              final isSelected = _selectedMethod == i;
              return GestureDetector(
                onTap: () => setState(() => _selectedMethod = i),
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
                      width: isSelected ? 1.5 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 44.w,
                        height: 44.w,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primarySurface
                              : AppColors.surfaceVariant,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusMd.r),
                        ),
                        child: Icon(method.icon,
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.textSecondary,
                            size: 22.sp),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(method.label,
                                style: AppTextStyles.titleSmall),
                            Text(method.subtitle,
                                style: AppTextStyles.bodySmall),
                          ],
                        ),
                      ),
                      if (isSelected)
                        Icon(Icons.check_circle_rounded,
                            color: AppColors.primary, size: 20.sp),
                    ],
                  ),
                ).animate().slideX(begin: 0.1, delay: Duration(milliseconds: 50 * i)).fadeIn(delay: Duration(milliseconds: 50 * i)),
              );
            }),

            SizedBox(height: AppSpacing.xl.h),

            AppPrimaryButton(
              label: AppStrings.proceedToPay,
              onPressed: _onPay,
            ),

            SizedBox(height: AppSpacing.xxl.h),
          ],
        ),
      ),
    );
  }
}

class _PaymentMethod {
  final String label;
  final IconData icon;
  final String subtitle;
  const _PaymentMethod(
      {required this.label, required this.icon, required this.subtitle});
}
