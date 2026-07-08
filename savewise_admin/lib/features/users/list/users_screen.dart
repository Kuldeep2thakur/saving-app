// lib/features/users/list/users_screen.dart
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
import '../../../models/user_account_model.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  final _searchController = TextEditingController();
  AccountStatus? _selectedStatusFilter;
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Filter logic
    final filteredUsers = AdminDummyData.users.where((user) {
      final matchesSearch = user.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          user.email.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          user.phone.contains(_searchQuery);
      final matchesStatus = _selectedStatusFilter == null || user.accountStatus == _selectedStatusFilter;
      return matchesSearch && matchesStatus;
    }).toList();

    return Column(
        children: [
          // Search & Filter header
          Container(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding.w, vertical: 12.h),
            decoration: const BoxDecoration(
              color: AppColors.surface,
              border: Border(bottom: BorderSide(color: AppColors.border, width: 1)),
            ),
            child: Column(
              children: [
                // Search bar
                TextField(
                  controller: _searchController,
                  style: AppTextStyles.bodyMedium,
                  decoration: InputDecoration(
                    hintText: 'Search users by name, email, phone...',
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
                  onChanged: (value) => setState(() => _searchQuery = value),
                ),
                SizedBox(height: 8.h),
                // Filter chips Row
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip('All Statuses', null),
                      SizedBox(width: 6.w),
                      _buildFilterChip('Active', AccountStatus.active),
                      SizedBox(width: 6.w),
                      _buildFilterChip('Suspended', AccountStatus.suspended),
                      SizedBox(width: 6.w),
                      _buildFilterChip('Frozen', AccountStatus.frozen),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // User Cards List
          Expanded(
            child: filteredUsers.isEmpty
                ? Center(
                    child: Text('No users match your criteria.', style: AppTextStyles.bodyMedium),
                  )
                : ListView.builder(
                    padding: EdgeInsets.all(AppSpacing.screenPadding.r),
                    itemCount: filteredUsers.length,
                    itemBuilder: (context, index) {
                      final user = filteredUsers[index];
                      return _buildUserCard(user)
                          .animate()
                          .fadeIn(duration: 300.ms, delay: Duration(milliseconds: 50 * index))
                          .slideX(begin: 0.1, duration: 300.ms, delay: Duration(milliseconds: 50 * index));
                    },
                  ),
          ),
        ],
      );
    }

  Widget _buildFilterChip(String label, AccountStatus? status) {
    final isSelected = _selectedStatusFilter == status;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => setState(() => _selectedStatusFilter = status),
      selectedColor: AppColors.primaryBlue.withOpacity(0.15),
      backgroundColor: AppColors.background,
      labelStyle: AppTextStyles.caption.copyWith(
        color: isSelected ? AppColors.primaryBlue : AppColors.textSecondary,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
    );
  }

  Widget _buildUserCard(UserAccountModel user) {
    Color statusColor;
    switch (user.accountStatus) {
      case AccountStatus.active:
        statusColor = AppColors.success;
        break;
      case AccountStatus.suspended:
        statusColor = AppColors.warning;
        break;
      case AccountStatus.frozen:
        statusColor = AppColors.error;
        break;
    }

    return Card(
      margin: EdgeInsets.only(bottom: 12.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
        side: const BorderSide(color: AppColors.border),
      ),
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.base.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar with initials
                Container(
                  width: 44.w,
                  height: 44.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primaryBlue.withOpacity(0.1),
                  ),
                  child: Center(
                    child: Text(
                      user.name.split(' ').map((e) => e[0]).join(''),
                      style: AppTextStyles.titleMedium.copyWith(color: AppColors.primaryBlue),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                // Name & details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user.name, style: AppTextStyles.titleLarge),
                      SizedBox(height: 2.h),
                      Text(user.phone, style: AppTextStyles.bodySmall),
                      Text(user.email, style: AppTextStyles.bodySmall),
                    ],
                  ),
                ),
                // Status badge
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: Text(
                    user.accountStatus.name.toUpperCase(),
                    style: AppTextStyles.overline.copyWith(color: statusColor, fontSize: 8.sp),
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            // Savings Info Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Savings Balance', style: AppTextStyles.caption),
                    Text(
                      AppFormatters.currency(user.savingsBalance),
                      style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('KYC Status', style: AppTextStyles.caption),
                    Text(
                      user.kycStatus.name.toUpperCase(),
                      style: AppTextStyles.titleSmall.copyWith(
                        color: user.kycStatus == KycStatus.verified
                            ? AppColors.success
                            : user.kycStatus == KycStatus.pending
                                ? AppColors.warning
                                : AppColors.error,
                        fontWeight: FontWeight.bold,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 16.h),
            // Buttons Row
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => context.push(AppRoutes.userDetails, extra: user.id),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.primaryBlue),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                    ),
                    child: Text('View', style: AppTextStyles.labelMedium.copyWith(color: AppColors.primaryBlue)),
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      _showSuspendDialog(context, user);
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.warning),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                    ),
                    child: Text('Suspend', style: AppTextStyles.labelMedium.copyWith(color: AppColors.warning)),
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.primaryTeal),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                    ),
                    child: Text('Edit', style: AppTextStyles.labelMedium.copyWith(color: AppColors.primaryTeal)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showSuspendDialog(BuildContext context, UserAccountModel user) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.surface,
          title: Text('Suspend Account', style: AppTextStyles.headlineSmall),
          content: Text('Are you sure you want to suspend the account of ${user.name}? This will block user access.', style: AppTextStyles.bodyMedium),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel', style: AppTextStyles.labelLarge.copyWith(color: AppColors.textSecondary)),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${user.name}\'s account suspended successfully.'),
                    backgroundColor: AppColors.success,
                  ),
                );
              },
              child: Text('Suspend', style: AppTextStyles.labelLarge.copyWith(color: AppColors.error)),
            ),
          ],
        );
      },
    );
  }
}
