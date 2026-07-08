// lib/features/users/details/user_details_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../dummy_data/admin_dummy_data.dart';
import '../../../core/utils/formatters.dart';
import '../../../models/user_account_model.dart';

class UserDetailsScreen extends StatefulWidget {
  final String userId;

  const UserDetailsScreen({super.key, required this.userId});

  @override
  State<UserDetailsScreen> createState() => _UserDetailsScreenState();
}

class _UserDetailsScreenState extends State<UserDetailsScreen> {
  late UserAccountModel _user;
  bool _isFrozen = false;

  @override
  void initState() {
    super.initState();
    _user = AdminDummyData.users.firstWhere(
      (u) => u.id == widget.userId,
      orElse: () => AdminDummyData.users.first,
    );
    _isFrozen = _user.accountStatus == AccountStatus.frozen;
  }

  void _toggleFreeze() {
    setState(() => _isFrozen = !_isFrozen);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isFrozen ? '🔒 Account frozen successfully.' : '🔓 Account unfrozen successfully.'),
        backgroundColor: _isFrozen ? AppColors.error : AppColors.success,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.screenPadding.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User profile header
            Container(
              padding: EdgeInsets.all(AppSpacing.base.r),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
                border: Border.all(color: AppColors.border, width: 1),
              ),
              child: Row(
                children: [
                  Container(
                    width: 64.w,
                    height: 64.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primaryBlue.withOpacity(0.1),
                    ),
                    child: Center(
                      child: Text(
                        _user.name.split(' ').map((e) => e[0]).join(''),
                        style: AppTextStyles.amountLarge.copyWith(color: AppColors.primaryBlue),
                      ),
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_user.name, style: AppTextStyles.headlineSmall.copyWith(fontWeight: FontWeight.bold)),
                        SizedBox(height: 4.h),
                        Text('Phone: ${_user.phone}', style: AppTextStyles.bodySmall),
                        Text('Email: ${_user.email}', style: AppTextStyles.bodySmall),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 400.ms),

            SizedBox(height: AppSpacing.lg.h),

            // Financial Summary stats
            Row(
              children: [
                _buildStatTile('Savings Balance', AppFormatters.currency(_user.savingsBalance), AppColors.success),
                SizedBox(width: 12.w),
                _buildStatTile('Locked Balance', AppFormatters.currency(_user.lockedBalance), AppColors.roleSuperAdmin),
              ],
            ).animate().slideY(begin: 0.1, delay: 100.ms).fadeIn(delay: 100.ms),

            SizedBox(height: AppSpacing.lg.h),

            // Linked Bank accounts list
            _buildSectionHeader('Bank Accounts'),
            SizedBox(height: AppSpacing.sm.h),
            Container(
              padding: EdgeInsets.all(AppSpacing.base.r),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  Text('🏦', style: TextStyle(fontSize: 24.sp)),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('HDFC Bank Limited', style: AppTextStyles.titleSmall),
                        Text('Savings Account: •••• 4716', style: AppTextStyles.caption),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                    decoration: BoxDecoration(
                      color: AppColors.successLight,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Text('PRIMARY', style: AppTextStyles.overline.copyWith(color: AppColors.success, fontSize: 8.sp)),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1, delay: 200.ms).fadeIn(delay: 200.ms),

            SizedBox(height: AppSpacing.lg.h),

            // KYC Documents Card
            _buildSectionHeader('KYC Verification'),
            SizedBox(height: AppSpacing.sm.h),
            Container(
              padding: EdgeInsets.all(AppSpacing.base.r),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  _buildDocStatusRow('Permanent Account Number (PAN)', _user.kycStatus),
                  const Divider(height: 20),
                  _buildDocStatusRow('Aadhaar Card (UIDAI)', _user.kycStatus),
                  const Divider(height: 20),
                  _buildDocStatusRow('Compliance Video Selfie', _user.kycStatus),
                ],
              ),
            ).animate().slideY(begin: 0.1, delay: 300.ms).fadeIn(delay: 300.ms),

            SizedBox(height: AppSpacing.xl.h),

            // Activity timeline
            _buildSectionHeader('Account Actions'),
            SizedBox(height: AppSpacing.sm.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(AppSpacing.base.r),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.info_outline_rounded, color: _isFrozen ? AppColors.error : AppColors.textSecondary, size: 20.sp),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Text(
                          _isFrozen ? 'User access is frozen.' : 'Freeze this account to block transfers.',
                          style: AppTextStyles.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  SizedBox(
                    width: double.infinity,
                    height: AppSpacing.buttonHeightMd.h,
                    child: ElevatedButton(
                      onPressed: _toggleFreeze,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _isFrozen ? AppColors.success : AppColors.error,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                      ),
                      child: Text(
                        _isFrozen ? 'Unfreeze Account' : 'Freeze Account',
                        style: AppTextStyles.buttonText.copyWith(color: Colors.white, fontSize: 14.sp),
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 400.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold),
    );
  }

  Widget _buildStatTile(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(AppSpacing.md.r),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: AppTextStyles.caption),
            SizedBox(height: 4.h),
            Text(value, style: AppTextStyles.titleLarge.copyWith(color: color, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildDocStatusRow(String label, KycStatus status) {
    final isVerified = status == KycStatus.verified;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: Text(label, style: AppTextStyles.bodyMedium)),
        Row(
          children: [
            Icon(
              isVerified ? Icons.check_circle_rounded : Icons.pending_actions_rounded,
              color: isVerified ? AppColors.success : AppColors.warning,
              size: 16.sp,
            ),
            SizedBox(width: 4.w),
            Text(
              isVerified ? 'Verified' : 'Pending',
              style: AppTextStyles.caption.copyWith(
                color: isVerified ? AppColors.success : AppColors.warning,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
