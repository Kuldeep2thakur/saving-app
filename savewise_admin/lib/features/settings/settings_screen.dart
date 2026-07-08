// lib/features/settings/settings_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _biometricsEnabled = false;
  String _selectedLanguage = 'English';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.screenPadding.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('App Specific', style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold)),
            SizedBox(height: AppSpacing.sm.h),

            // Settings options card
            Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  SwitchListTile(
                    value: _notificationsEnabled,
                    onChanged: (val) => setState(() => _notificationsEnabled = val),
                    activeColor: AppColors.primaryTeal,
                    title: Text('Push Notifications', style: AppTextStyles.labelMedium),
                    subtitle: Text('Receive system warnings and transactional audits', style: AppTextStyles.caption),
                  ),
                  const Divider(),
                  SwitchListTile(
                    value: _biometricsEnabled,
                    onChanged: (val) => setState(() => _biometricsEnabled = val),
                    activeColor: AppColors.primaryTeal,
                    title: Text('Biometric Authentication', style: AppTextStyles.labelMedium),
                    subtitle: Text('Secure portal entries using fingerprint / Face ID', style: AppTextStyles.caption),
                  ),
                  const Divider(),
                  ListTile(
                    title: Text('Active Language', style: AppTextStyles.labelMedium),
                    subtitle: Text(_selectedLanguage, style: AppTextStyles.caption),
                    trailing: DropdownButton<String>(
                      value: _selectedLanguage,
                      dropdownColor: AppColors.surface,
                      style: AppTextStyles.bodyMedium,
                      underline: const SizedBox(),
                      items: const [
                        DropdownMenuItem(value: 'English', child: Text('English')),
                        DropdownMenuItem(value: 'Hindi', child: Text('Hindi')),
                      ],
                      onChanged: (val) {
                        if (val != null) setState(() => _selectedLanguage = val);
                      },
                    ),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1).fadeIn(),

            SizedBox(height: AppSpacing.lg.h),

            Text('Legal & Security compliance', style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold)),
            SizedBox(height: AppSpacing.sm.h),
            Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.description_outlined, color: AppColors.textSecondary),
                    title: Text('Terms of Service', style: AppTextStyles.labelMedium),
                    trailing: Icon(Icons.chevron_right_rounded, color: AppColors.textTertiary, size: 20.sp),
                    onTap: () {},
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.shield_outlined, color: AppColors.textSecondary),
                    title: Text('Privacy Policy Statement', style: AppTextStyles.labelMedium),
                    trailing: Icon(Icons.chevron_right_rounded, color: AppColors.textTertiary, size: 20.sp),
                    onTap: () {},
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1, delay: 100.ms).fadeIn(),
          ],
        ),
      ),
    );
  }
}
