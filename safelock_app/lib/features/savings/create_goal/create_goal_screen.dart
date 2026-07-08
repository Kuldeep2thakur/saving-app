// lib/features/savings/create_goal/create_goal_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';

import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/utils/formatters.dart';

class CreateGoalScreen extends StatefulWidget {
  const CreateGoalScreen({super.key});

  @override
  State<CreateGoalScreen> createState() => _CreateGoalScreenState();
}

class _CreateGoalScreenState extends State<CreateGoalScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _targetController = TextEditingController();
  final _savedController = TextEditingController();

  String _selectedEmoji = '🎯';
  DateTime? _withdrawalDate;
  int _lockPeriod = 12;

  static const List<String> _emojis = [
    '✈️', '💻', '🏠', '🚗', '💍', '🏥', '📚', '🎮',
    '👟', '🎯', '🌴', '💰', '🏖️', '🎁', '🔑', '⭐',
  ];

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 30)),
      firstDate: DateTime.now().add(const Duration(days: 7)),
      lastDate: DateTime.now().add(const Duration(days: 3650)),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(primary: AppColors.primary),
        ),
        child: child!,
      ),
    );
    if (date != null) setState(() => _withdrawalDate = date);
  }

  void _onCreate() {
    if (_formKey.currentState?.validate() ?? false) {
      context.pop();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _targetController.dispose();
    _savedController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: const AppCustomAppBar(title: AppStrings.createGoal),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: AppSpacing.xl.h),

              // Emoji picker
              Text('Goal Icon', style: AppTextStyles.titleMedium),
              SizedBox(height: AppSpacing.md.h),
              Container(
                padding: EdgeInsets.all(AppSpacing.md.r),
                decoration: BoxDecoration(
                  color: AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
                ),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 8,
                    mainAxisSpacing: 8.h,
                    crossAxisSpacing: 8.w,
                  ),
                  itemCount: _emojis.length,
                  itemBuilder: (_, i) {
                    final emoji = _emojis[i];
                    final isSelected = emoji == _selectedEmoji;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedEmoji = emoji),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primarySurface
                              : Colors.transparent,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusSm.r),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.primary
                                : Colors.transparent,
                          ),
                        ),
                        child: Center(
                          child: Text(emoji,
                              style: TextStyle(fontSize: 20.sp)),
                        ),
                      ),
                    );
                  },
                ),
              ),

              SizedBox(height: AppSpacing.xl.h),

              // Goal name
              AppTextField(
                label: AppStrings.goalName,
                hint: 'e.g., Goa Trip, New Laptop',
                controller: _nameController,
                validator: (v) =>
                    v?.isEmpty ?? true ? 'Please enter a goal name' : null,
              ).animate().slideY(begin: 0.2, delay: 100.ms).fadeIn(delay: 100.ms),

              SizedBox(height: AppSpacing.base.h),

              // Target amount
              AppTextField(
                label: AppStrings.targetAmount,
                hint: '₹ 0',
                controller: _targetController,
                keyboardType: TextInputType.number,
                prefixIcon: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
                  child: Text('₹', style: AppTextStyles.titleMedium),
                ),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (v) {
                  if (v?.isEmpty ?? true) return 'Enter target amount';
                  if (int.parse(v!) < 1000) return 'Minimum ₹1,000';
                  return null;
                },
              ).animate().slideY(begin: 0.2, delay: 150.ms).fadeIn(delay: 150.ms),

              SizedBox(height: AppSpacing.base.h),

              // Initial deposit
              AppTextField(
                label: 'Initial Deposit (optional)',
                hint: '₹ 0',
                controller: _savedController,
                keyboardType: TextInputType.number,
                prefixIcon: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
                  child: Text('₹', style: AppTextStyles.titleMedium),
                ),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              ).animate().slideY(begin: 0.2, delay: 200.ms).fadeIn(delay: 200.ms),

              SizedBox(height: AppSpacing.base.h),

              // Withdrawal date
              GestureDetector(
                onTap: _pickDate,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppStrings.withdrawalDate,
                        style: AppTextStyles.titleMedium),
                    SizedBox(height: 8.h),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(AppSpacing.base.r),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceVariant,
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusLg.r),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.calendar_today_outlined,
                              color: AppColors.primary, size: 20.sp),
                          SizedBox(width: 12.w),
                          Text(
                            _withdrawalDate == null
                                ? 'Pick a future date'
                                : AppFormatters.date(_withdrawalDate!),
                            style: _withdrawalDate == null
                                ? AppTextStyles.bodyMedium
                                    .copyWith(color: AppColors.textTertiary)
                                : AppTextStyles.bodyLarge,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().slideY(begin: 0.2, delay: 250.ms).fadeIn(delay: 250.ms),

              SizedBox(height: AppSpacing.base.h),

              // Lock period
              Text(AppStrings.lockPeriod, style: AppTextStyles.titleMedium),
              SizedBox(height: AppSpacing.md.h),
              Wrap(
                spacing: 8.w,
                runSpacing: 8.h,
                children: [6, 12, 18, 24, 36].map((months) {
                  final isSelected = _lockPeriod == months;
                  return GestureDetector(
                    onTap: () => setState(() => _lockPeriod = months),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 8.h),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.surfaceVariant,
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusRound.r),
                        border: Border.all(
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.border),
                      ),
                      child: Text(
                        '$months Months',
                        style: AppTextStyles.labelMedium.copyWith(
                          color: isSelected ? Colors.white : AppColors.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              SizedBox(height: AppSpacing.xxl.h),

              AppPrimaryButton(
                label: 'Create Goal',
                onPressed: _onCreate,
              ).animate().slideY(begin: 0.2, delay: 300.ms).fadeIn(delay: 300.ms),

              SizedBox(height: AppSpacing.xl.h),
            ],
          ),
        ),
      ),
    );
  }
}
