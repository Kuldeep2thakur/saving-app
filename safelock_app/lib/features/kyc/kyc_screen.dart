// lib/features/kyc/kyc_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/widgets/app_app_bar.dart';
import '../../core/widgets/app_button.dart';

class KycScreen extends StatefulWidget {
  const KycScreen({super.key});

  @override
  State<KycScreen> createState() => _KycScreenState();
}

class _KycScreenState extends State<KycScreen> {
  final _steps = ['Aadhaar', 'PAN', 'Selfie'];
  int _currentStep = 0;

  final Map<String, bool> _uploaded = {
    'Aadhaar': false,
    'PAN': false,
    'Selfie': false,
  };

  bool get _allUploaded =>
      _uploaded.values.every((v) => v);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppCustomAppBar(title: AppStrings.kycVerification),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding.w),
        child: Column(
          children: [
            SizedBox(height: AppSpacing.xl.h),

            // Progress steps
            Row(
              children: _steps.asMap().entries.map((e) {
                final i = e.key;
                final step = e.value;
                final isDone = _uploaded[step] ?? false;
                final isCurrent = i == _currentStep;
                return Expanded(
                  child: Row(
                    children: [
                      Column(
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: 36.w,
                            height: 36.w,
                            decoration: BoxDecoration(
                              color: isDone
                                  ? AppColors.success
                                  : isCurrent
                                      ? AppColors.primary
                                      : AppColors.border,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: isDone
                                  ? Icon(Icons.check_rounded,
                                      color: Colors.white, size: 18.sp)
                                  : Text('${i + 1}',
                                      style: AppTextStyles.titleSmall.copyWith(
                                          color: isCurrent
                                              ? Colors.white
                                              : AppColors.textTertiary)),
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(step,
                              style: AppTextStyles.caption.copyWith(
                                  color: isCurrent
                                      ? AppColors.primary
                                      : AppColors.textTertiary)),
                        ],
                      ),
                      if (i < _steps.length - 1)
                        Expanded(
                          child: Container(
                            height: 2.h,
                            color: isDone ? AppColors.success : AppColors.border,
                          ),
                        ),
                    ],
                  ),
                );
              }).toList(),
            ).animate().fadeIn(),

            SizedBox(height: AppSpacing.xxl.h),

            // Document upload cards
            ..._steps.asMap().entries.map((e) {
              final i = e.key;
              final step = e.value;
              final isUploaded = _uploaded[step] ?? false;

              return _DocumentCard(
                index: i,
                title: step == 'Aadhaar'
                    ? AppStrings.aadhaarCard
                    : step == 'PAN'
                        ? AppStrings.panCard
                        : AppStrings.selfieVerification,
                subtitle: step == 'Aadhaar'
                    ? 'Front & back photo of your Aadhaar card'
                    : step == 'PAN'
                        ? 'Clear photo of your PAN card'
                        : 'Take a clear selfie for facial verification',
                icon: step == 'Selfie'
                    ? Icons.face_rounded
                    : Icons.credit_card_rounded,
                isUploaded: isUploaded,
                onUpload: () {
                  setState(() {
                    _uploaded[step] = true;
                    if (i == _currentStep && _currentStep < _steps.length - 1) {
                      _currentStep++;
                    }
                  });
                },
              );
            }),

            SizedBox(height: AppSpacing.xl.h),

            if (_allUploaded)
              AppPrimaryButton(
                label: '✅ Submit for Verification',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('KYC submitted! Verification takes 24-48 hours.'),
                      backgroundColor: AppColors.success,
                    ),
                  );
                  Navigator.of(context).pop();
                },
              ).animate().slideY(begin: 0.2).fadeIn(),

            SizedBox(height: AppSpacing.xxl.h),
          ],
        ),
      ),
    );
  }
}

class _DocumentCard extends StatelessWidget {
  final int index;
  final String title;
  final String subtitle;
  final IconData icon;
  final bool isUploaded;
  final VoidCallback onUpload;

  const _DocumentCard({
    required this.index,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.isUploaded,
    required this.onUpload,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(AppSpacing.base.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
        border: Border.all(
          color: isUploaded
              ? AppColors.success.withOpacity(0.4)
              : AppColors.border,
          width: isUploaded ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor.withOpacity(0.06),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 56.w,
            height: 56.w,
            decoration: BoxDecoration(
              color: isUploaded
                  ? AppColors.successLight
                  : AppColors.primarySurface,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
            ),
            child: isUploaded
                ? Icon(Icons.check_rounded,
                    color: AppColors.success, size: 28.sp)
                : Icon(icon, color: AppColors.primary, size: 28.sp),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.titleSmall),
                SizedBox(height: 4.h),
                Text(subtitle,
                    style: AppTextStyles.bodySmall, maxLines: 2),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          GestureDetector(
            onTap: isUploaded ? null : onUpload,
            child: Container(
              padding:
                  EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: isUploaded
                    ? AppColors.successLight
                    : AppColors.primary,
                borderRadius:
                    BorderRadius.circular(AppSpacing.radiusSm.r),
              ),
              child: Text(
                isUploaded ? 'Uploaded' : 'Upload',
                style: AppTextStyles.labelSmall.copyWith(
                  color: isUploaded ? AppColors.success : Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    ).animate().slideX(
        begin: 0.1,
        delay: Duration(milliseconds: 100 * index),
        duration: 300.ms);
  }
}
