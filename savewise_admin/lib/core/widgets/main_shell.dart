// lib/core/widgets/main_shell.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../constants/app_text_styles.dart';
import '../routes/app_routes.dart';
import 'custom_app_bar.dart';
import 'custom_drawer.dart';

class MainShell extends StatelessWidget {
  final Widget child;

  const MainShell({super.key, required this.child});

  int _getCurrentIndex(String location) {
    if (location.startsWith(AppRoutes.dashboard) ||
        location.startsWith(AppRoutes.kyc) ||
        location.startsWith(AppRoutes.notifications) ||
        location.startsWith(AppRoutes.reports) ||
        location.startsWith(AppRoutes.support) ||
        location.startsWith(AppRoutes.rewards)) {
      return 0;
    }
    if (location.startsWith(AppRoutes.users) ||
        location.startsWith(AppRoutes.userDetails)) {
      return 1;
    }
    if (location.startsWith(AppRoutes.transactions) ||
        location.startsWith(AppRoutes.deposits) ||
        location.startsWith(AppRoutes.withdrawals) ||
        location.startsWith(AppRoutes.goals) ||
        location.startsWith(AppRoutes.roundup) ||
        location.startsWith(AppRoutes.banks)) {
      return 2;
    }
    if (location.startsWith(AppRoutes.analytics)) {
      return 3;
    }
    if (location.startsWith(AppColors.roleCompliance.toString()) || // just in case
        location.startsWith(AppRoutes.profile) ||
        location.startsWith(AppRoutes.settings)) {
      return 4;
    }
    return 0;
  }

  String _getAppBarTitle(String location) {
    if (location.startsWith(AppRoutes.dashboard)) return 'Dashboard';
    if (location.startsWith(AppRoutes.userDetails)) return 'User Details';
    if (location.startsWith(AppRoutes.users)) return 'Users List';
    if (location.startsWith(AppRoutes.transactions)) return 'Transactions';
    if (location.startsWith(AppRoutes.deposits)) return 'Deposits';
    if (location.startsWith(AppRoutes.withdrawals)) return 'Withdraw Requests';
    if (location.startsWith(AppRoutes.goals)) return 'Savings Goals';
    if (location.startsWith(AppRoutes.roundup)) return 'Round-Up Analytics';
    if (location.startsWith(AppRoutes.kyc)) return 'KYC Verification';
    if (location.startsWith(AppRoutes.banks)) return 'Linked Banks';
    if (location.startsWith(AppRoutes.notifications)) return 'Netifications';
    if (location.startsWith(AppRoutes.reports)) return 'Reports';
    if (location.startsWith(AppRoutes.analytics)) return 'System Analytics';
    if (location.startsWith(AppRoutes.support)) return 'Support Tickets';
    if (location.startsWith(AppRoutes.rewards)) return 'Rewards Milestones';
    if (location.startsWith(AppRoutes.profile)) return 'Admin Profile';
    if (location.startsWith(AppRoutes.settings)) return 'Settings';
    return 'SaveWise Admin';
  }

  bool _showBackButton(String location) {
    // Sub-screens should show back button
    return location == AppRoutes.userDetails ||
        location == AppRoutes.deposits ||
        location == AppRoutes.withdrawals ||
        location == AppRoutes.goals ||
        location == AppRoutes.roundup ||
        location == AppRoutes.banks ||
        location == AppRoutes.settings ||
        location == AppRoutes.kyc ||
        location == AppRoutes.support ||
        location == AppRoutes.reports ||
        location == AppRoutes.notifications ||
        location == AppRoutes.rewards;
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final currentIndex = _getCurrentIndex(location);
    final appBarTitle = _getAppBarTitle(location);
    final isSubPage = _showBackButton(location);

    return Scaffold(
      appBar: CustomAppBar(
        title: appBarTitle,
        showBackButton: isSubPage,
      ),
      drawer: CustomDrawer(activeRoute: location),
      body: child,
      bottomNavigationBar: Container(
        height: AppSpacing.bottomNavHeight.h + MediaQuery.paddingOf(context).bottom,
        decoration: BoxDecoration(
          color: AppColors.surface,
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowColor.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, -4),
            ),
          ],
          border: const Border(top: BorderSide(color: AppColors.border, width: 1)),
        ),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildBottomNavItem(
                context,
                icon: Icons.dashboard_rounded,
                label: 'Dashboard',
                isActive: currentIndex == 0,
                onTap: () => context.go(AppRoutes.dashboard),
              ),
              _buildBottomNavItem(
                context,
                icon: Icons.people_rounded,
                label: 'Users',
                isActive: currentIndex == 1,
                onTap: () => context.go(AppRoutes.users),
              ),
              // Center FAB-style Button for transactions
              GestureDetector(
                onTap: () => context.go(AppRoutes.transactions),
                child: Container(
                  width: 48.w,
                  height: 48.w,
                  margin: EdgeInsets.only(bottom: 4.h),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppColors.premiumTealGradient,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryTeal.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.swap_horiz_rounded,
                    color: Colors.white,
                    size: 26.sp,
                  ),
                ),
              ),
              _buildBottomNavItem(
                context,
                icon: Icons.bar_chart_rounded,
                label: 'Analytics',
                isActive: currentIndex == 3,
                onTap: () => context.go(AppRoutes.analytics),
              ),
              _buildBottomNavItem(
                context,
                icon: Icons.person_rounded,
                label: 'Profile',
                isActive: currentIndex == 4,
                onTap: () => context.go(AppRoutes.profile),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isActive ? AppColors.primaryBlue : AppColors.textTertiary,
              size: 22.sp,
            ),
            SizedBox(height: 2.h),
            Text(
              label,
              style: AppTextStyles.caption.copyWith(
                color: isActive ? AppColors.primaryBlue : AppColors.textTertiary,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                fontSize: 10.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
