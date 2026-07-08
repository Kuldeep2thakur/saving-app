// lib/core/widgets/custom_drawer.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../constants/app_text_styles.dart';
import '../routes/app_routes.dart';

class CustomDrawer extends StatelessWidget {
  final String activeRoute;

  const CustomDrawer({super.key, required this.activeRoute});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.background,
      child: Column(
        children: [
          // Drawer Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(
              top: 50.h,
              bottom: 20.h,
              left: 20.w,
              right: 20.w,
            ),
            decoration: const BoxDecoration(
              gradient: AppColors.darkBlueGradient,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 48.w,
                      height: 48.w,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white12,
                      ),
                      child: Center(
                        child: Text(
                          'RS',
                          style: AppTextStyles.amountSmall.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Rohit Songe',
                          style: AppTextStyles.titleLarge.copyWith(color: Colors.white),
                        ),
                        SizedBox(height: 2.h),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                          decoration: BoxDecoration(
                            color: AppColors.roleSuperAdmin.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(4.r),
                            border: Border.all(color: AppColors.roleSuperAdmin.withOpacity(0.3)),
                          ),
                          child: Text(
                            AppStrings.superAdmin,
                            style: AppTextStyles.overline.copyWith(
                              color: Colors.white,
                              fontSize: 9.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Scrollable Menu Items
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              children: [
                _buildDrawerItem(
                  context,
                  title: AppStrings.menuHome,
                  icon: Icons.dashboard_outlined,
                  route: AppRoutes.dashboard,
                ),
                _buildDrawerItem(
                  context,
                  title: AppStrings.menuUsers,
                  icon: Icons.people_outline_rounded,
                  route: AppRoutes.users,
                ),
                _buildDrawerItem(
                  context,
                  title: AppStrings.menuTransactions,
                  icon: Icons.receipt_long_outlined,
                  route: AppRoutes.transactions,
                ),
                _buildDrawerItem(
                  context,
                  title: AppStrings.menuDeposits,
                  icon: Icons.south_west_rounded,
                  route: AppRoutes.deposits,
                ),
                _buildDrawerItem(
                  context,
                  title: AppStrings.menuWithdrawals,
                  icon: Icons.north_east_rounded,
                  route: AppRoutes.withdrawals,
                ),
                _buildDrawerItem(
                  context,
                  title: AppStrings.menuGoals,
                  icon: Icons.savings_outlined,
                  route: AppRoutes.goals,
                ),
                _buildDrawerItem(
                  context,
                  title: AppStrings.menuRoundUp,
                  icon: Icons.rotate_right_rounded,
                  route: AppRoutes.roundup,
                ),
                _buildDrawerItem(
                  context,
                  title: AppStrings.menuKyc,
                  icon: Icons.verified_user_outlined,
                  route: AppRoutes.kyc,
                ),
                _buildDrawerItem(
                  context,
                  title: AppStrings.menuBanks,
                  icon: Icons.account_balance_outlined,
                  route: AppRoutes.banks,
                ),
                _buildDrawerItem(
                  context,
                  title: AppStrings.menuNotifications,
                  icon: Icons.notifications_outlined,
                  route: AppRoutes.notifications,
                ),
                _buildDrawerItem(
                  context,
                  title: AppStrings.menuReports,
                  icon: Icons.description_outlined,
                  route: AppRoutes.reports,
                ),
                _buildDrawerItem(
                  context,
                  title: AppStrings.menuAnalytics,
                  icon: Icons.bar_chart_outlined,
                  route: AppRoutes.analytics,
                ),
                _buildDrawerItem(
                  context,
                  title: AppStrings.menuSupport,
                  icon: Icons.support_agent_rounded,
                  route: AppRoutes.support,
                ),
                _buildDrawerItem(
                  context,
                  title: AppStrings.menuRewards,
                  icon: Icons.card_giftcard_rounded,
                  route: AppRoutes.rewards,
                ),
                const Divider(),
                _buildDrawerItem(
                  context,
                  title: AppStrings.menuProfile,
                  icon: Icons.person_outline_rounded,
                  route: AppRoutes.profile,
                ),
                _buildDrawerItem(
                  context,
                  title: AppStrings.menuSettings,
                  icon: Icons.settings_outlined,
                  route: AppRoutes.settings,
                ),
                ListTile(
                  leading: const Icon(Icons.logout_rounded, color: AppColors.error),
                  title: Text(
                    'Logout',
                    style: AppTextStyles.labelMedium.copyWith(color: AppColors.error, fontWeight: FontWeight.bold),
                  ),
                  onTap: () => context.go(AppRoutes.login),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context, {
    required String title,
    required IconData icon,
    required String route,
  }) {
    final isActive = activeRoute == route;
    return ListTile(
      selected: isActive,
      selectedTileColor: AppColors.primaryBlue.withOpacity(0.08),
      leading: Icon(
        icon,
        color: isActive ? AppColors.primaryBlue : AppColors.textSecondary,
      ),
      title: Text(
        title,
        style: AppTextStyles.labelLarge.copyWith(
          color: isActive ? AppColors.primaryBlue : AppColors.textPrimary,
          fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
        ),
      ),
      onTap: () {
        Navigator.of(context).pop(); // Close drawer
        if (!isActive) {
          context.go(route);
        }
      },
    );
  }
}
