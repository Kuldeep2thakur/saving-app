// lib/features/roundup/roundup_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/widgets/app_app_bar.dart';
import '../../core/utils/formatters.dart';
import '../../dummy_data/dummy_data.dart';

class RoundupScreen extends StatefulWidget {
  const RoundupScreen({super.key});

  @override
  State<RoundupScreen> createState() => _RoundupScreenState();
}

class _RoundupScreenState extends State<RoundupScreen> {
  bool _isEnabled = true;
  int _roundUpTo = 50;

  static const List<int> _options = [10, 25, 50, 100];

  double get _estimatedMonthlySavings {
    final total = DummyData.roundUpTransactions.fold(
      0.0,
      (sum, t) {
        final saved = t['saved'] as int;
        return sum + (saved * (_roundUpTo / 50));
      },
    );
    return total * 4; // multiply for month estimate
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppCustomAppBar(title: AppStrings.roundUpSavings),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: AppSpacing.xl.h),

            // Hero card
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(AppSpacing.xl.r),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl.r),
              ),
              child: Column(
                children: [
                  Text('🔄', style: TextStyle(fontSize: 48.sp)),
                  SizedBox(height: 12.h),
                  Text(
                    AppStrings.roundUpSavings,
                    style: AppTextStyles.headlineMedium
                        .copyWith(color: Colors.white),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    AppStrings.roundUpDesc,
                    style: AppTextStyles.bodySmall
                        .copyWith(color: Colors.white70),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.2).fadeIn(),

            SizedBox(height: AppSpacing.xl.h),

            // Enable toggle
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
              child: Row(
                children: [
                  Container(
                    width: 44.w,
                    height: 44.w,
                    decoration: BoxDecoration(
                      color: _isEnabled
                          ? AppColors.primarySurface
                          : AppColors.surfaceVariant,
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusMd.r),
                    ),
                    child: Icon(Icons.rotate_right_rounded,
                        color: _isEnabled
                            ? AppColors.primary
                            : AppColors.textTertiary,
                        size: 22.sp),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(AppStrings.enableRoundUp,
                            style: AppTextStyles.titleSmall),
                        Text(
                          _isEnabled
                              ? 'Auto-saving your spare change'
                              : 'Tap to enable round-up savings',
                          style: AppTextStyles.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: _isEnabled,
                    onChanged: (v) => setState(() => _isEnabled = v),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.2, delay: 100.ms).fadeIn(delay: 100.ms),

            SizedBox(height: AppSpacing.xl.h),

            // Round to options
            Text('Round Up To', style: AppTextStyles.titleMedium),
            SizedBox(height: AppSpacing.md.h),
            Row(
              children: _options.map((opt) {
                final isSelected = _roundUpTo == opt;
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                        right: opt != _options.last ? 8.w : 0),
                    child: GestureDetector(
                      onTap: _isEnabled
                          ? () => setState(() => _roundUpTo = opt)
                          : null,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.surface,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusMd.r),
                          border: Border.all(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.border),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color:
                                        AppColors.primary.withOpacity(0.25),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  )
                                ]
                              : [],
                        ),
                        child: Center(
                          child: Text(
                            '₹$opt',
                            style: AppTextStyles.titleMedium.copyWith(
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ).animate().slideY(begin: 0.2, delay: 200.ms).fadeIn(delay: 200.ms),

            SizedBox(height: AppSpacing.xl.h),

            // Estimated monthly savings
            Container(
              padding: EdgeInsets.all(AppSpacing.base.r),
              decoration: BoxDecoration(
                color: AppColors.successLight,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
                border: Border.all(color: AppColors.success.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.trending_up_rounded,
                      color: AppColors.success, size: 24.sp),
                  SizedBox(width: 12.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(AppStrings.estimatedMonthlySavings,
                          style: AppTextStyles.labelMedium
                              .copyWith(color: AppColors.success)),
                      Text(
                        AppFormatters.currency(_estimatedMonthlySavings),
                        style: AppTextStyles.amountMedium
                            .copyWith(color: AppColors.success),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.2, delay: 300.ms).fadeIn(delay: 300.ms),

            SizedBox(height: AppSpacing.xl.h),

            // Live preview
            Text(AppStrings.livePreview, style: AppTextStyles.titleMedium),
            SizedBox(height: AppSpacing.md.h),

            ...DummyData.roundUpTransactions.asMap().entries.map((entry) {
              final i = entry.key;
              final t = entry.value;
              final original = t['original'] as int;
              final rounded = (original / _roundUpTo).ceil() * _roundUpTo;
              final saved = rounded - original;

              return Container(
                margin: EdgeInsets.only(bottom: 8.h),
                padding: EdgeInsets.all(AppSpacing.base.r),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius:
                      BorderRadius.circular(AppSpacing.radiusMd.r),
                  boxShadow: [
                    BoxShadow(
                        color: AppColors.shadowColor.withOpacity(0.04),
                        blurRadius: 6),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40.w,
                      height: 40.w,
                      decoration: BoxDecoration(
                        color: AppColors.primarySurface,
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusMd.r),
                      ),
                      child: Center(
                        child: Text('🛒',
                            style: TextStyle(fontSize: 18.sp)),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(t['merchant'] as String,
                              style: AppTextStyles.titleSmall),
                          Text('₹$original → ₹$rounded',
                              style: AppTextStyles.bodySmall),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 10.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: AppColors.successLight,
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusRound.r),
                      ),
                      child: Text(
                        '+₹$saved',
                        style: AppTextStyles.labelMedium
                            .copyWith(color: AppColors.success),
                      ),
                    ),
                  ],
                ),
              ).animate().slideX(begin: 0.1, delay: Duration(milliseconds: 400 + 50 * i)).fadeIn(delay: Duration(milliseconds: 400 + 50 * i));
            }),

            SizedBox(height: AppSpacing.xxl.h),
          ],
        ),
      ),
    );
  }
}
