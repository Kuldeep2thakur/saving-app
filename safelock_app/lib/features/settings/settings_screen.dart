// lib/features/settings/settings_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/widgets/app_app_bar.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _darkMode = false;
  bool _notifications = true;
  bool _biometric = false;
  String _language = 'English';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppCustomAppBar(title: AppStrings.settings),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.screenPadding.r),
        children: [
          SizedBox(height: AppSpacing.sm.h),

          // Preferences
          _SettingsGroup(
            title: 'Preferences',
            children: [
              _ToggleTile(
                icon: Icons.dark_mode_outlined,
                label: AppStrings.darkMode,
                color: const Color(0xFF6366F1),
                value: _darkMode,
                onChanged: (v) => setState(() => _darkMode = v),
              ),
              _ToggleTile(
                icon: Icons.notifications_outlined,
                label: AppStrings.notificationsToggle,
                color: AppColors.accent,
                value: _notifications,
                onChanged: (v) => setState(() => _notifications = v),
                subtitle: '1 Minute',
              ),
              _ToggleTile(
                icon: Icons.color_lens_outlined,
                label: 'Change PRI',
                color: AppColors.primary,
                value: true,
                onChanged: null,
              ),
              _ToggleTile(
                icon: Icons.fingerprint_rounded,
                label: AppStrings.biometricLogin,
                color: AppColors.success,
                value: _biometric,
                onChanged: (v) => setState(() => _biometric = v),
              ),
            ],
          ).animate().slideY(begin: 0.2).fadeIn(),

          SizedBox(height: AppSpacing.base.h),

          // Account
          _SettingsGroup(
            title: 'Account',
            children: [
              _NavTile(
                icon: Icons.language_rounded,
                label: AppStrings.language,
                color: AppColors.info,
                trailing: Text(_language, style: AppTextStyles.labelMedium),
                onTap: () {},
              ),
              _NavTile(
                icon: Icons.privacy_tip_outlined,
                label: AppStrings.privacy,
                color: const Color(0xFF8B5CF6),
                onTap: () {},
              ),
              _NavTile(
                icon: Icons.description_outlined,
                label: AppStrings.termsConditions,
                color: AppColors.textSecondary,
                onTap: () {},
              ),
              _NavTile(
                icon: Icons.info_outline_rounded,
                label: AppStrings.aboutSafelock,
                color: AppColors.primary,
                trailing: Text('v1.0.0', style: AppTextStyles.caption),
                onTap: () {},
              ),
            ],
          ).animate().slideY(begin: 0.2, delay: 100.ms).fadeIn(delay: 100.ms),

          SizedBox(height: AppSpacing.xl.h),
        ],
      ),
    );
  }
}

class _SettingsGroup extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _SettingsGroup({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: 8.h, left: 4.w),
          child: Text(title,
              style: AppTextStyles.labelMedium
                  .copyWith(color: AppColors.textTertiary)),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
            boxShadow: [
              BoxShadow(
                  color: AppColors.shadowColor.withOpacity(0.06),
                  blurRadius: 8),
            ],
          ),
          child: Column(
            children: children.asMap().entries.map((e) {
              final isLast = e.key == children.length - 1;
              return Column(
                children: [
                  e.value,
                  if (!isLast)
                    Divider(height: 1, indent: 56.w, color: AppColors.divider),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _ToggleTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool value;
  final void Function(bool)? onChanged;
  final String? subtitle;

  const _ToggleTile({
    required this.icon,
    required this.label,
    required this.color,
    required this.value,
    required this.onChanged,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
      secondary: Container(
        width: 36.w,
        height: 36.w,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Icon(icon, color: color, size: 18.sp),
      ),
      title: Text(label, style: AppTextStyles.titleSmall),
      subtitle: subtitle != null
          ? Text(subtitle!, style: AppTextStyles.caption)
          : null,
      value: value,
      onChanged: onChanged,
    );
  }
}

class _NavTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Widget? trailing;
  final VoidCallback onTap;

  const _NavTile({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
      leading: Container(
        width: 36.w,
        height: 36.w,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Icon(icon, color: color, size: 18.sp),
      ),
      title: Text(label, style: AppTextStyles.titleSmall),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailing != null) ...[trailing!, SizedBox(width: 6.w)],
          Icon(Icons.arrow_forward_ios_rounded,
              size: 14.sp, color: AppColors.textTertiary),
        ],
      ),
    );
  }
}
