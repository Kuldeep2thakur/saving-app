// lib/features/profile/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/routes/app_routes.dart';
import '../../dummy_data/dummy_data.dart';
import '../../core/utils/formatters.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = DummyData.currentUser;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // Gradient header
          SliverAppBar(
            expandedHeight: 220.h,
            pinned: true,
            backgroundColor: AppColors.primary,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.cardGradient,
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 20.h),
                      // Avatar
                      Container(
                        width: 80.w,
                        height: 80.w,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: Colors.white, width: 3),
                        ),
                        child: Center(
                          child: Text(
                            user.name[0],
                            style: AppTextStyles.displayMedium
                                .copyWith(color: Colors.white),
                          ),
                        ),
                      ).animate().scale(duration: 400.ms).fadeIn(),

                      SizedBox(height: 10.h),

                      Text(
                        user.name,
                        style: AppTextStyles.headlineMedium
                            .copyWith(color: Colors.white),
                      ).animate().slideY(begin: 0.3, delay: 100.ms).fadeIn(delay: 100.ms),

                      SizedBox(height: 2.h),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            user.phone,
                            style: AppTextStyles.bodySmall
                                .copyWith(color: Colors.white70),
                          ),
                          SizedBox(width: 8.w),
                          if (user.isKycVerified)
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8.w, vertical: 2.h),
                              decoration: BoxDecoration(
                                color: AppColors.success.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(
                                    AppSpacing.radiusRound.r),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.verified_rounded,
                                      size: 12.sp,
                                      color: AppColors.success),
                                  SizedBox(width: 3.w),
                                  Text('KYC Verified',
                                      style: AppTextStyles.caption.copyWith(
                                          color: AppColors.success)),
                                ],
                              ),
                            ),
                        ],
                      ).animate().fadeIn(delay: 200.ms),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: EdgeInsets.all(AppSpacing.screenPadding.r),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Stats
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
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _StatItem('Total Saved',
                          AppFormatters.currency(DummyData.totalSaved)),
                      Container(
                          width: 1, height: 40.h, color: AppColors.divider),
                      _StatItem('Goals', '${DummyData.goals.length}'),
                      Container(
                          width: 1, height: 40.h, color: AppColors.divider),
                      _StatItem('Points', '${user.rewardPoints}'),
                    ],
                  ),
                ).animate().slideY(begin: 0.2).fadeIn(),

                SizedBox(height: AppSpacing.xl.h),

                // Menu groups
                _MenuGroup(
                  title: 'Account',
                  items: [
                    _MenuItem(
                        icon: Icons.person_outline_rounded,
                        label: AppStrings.personalInfo,
                        color: AppColors.primary,
                        onTap: () {}),
                    _MenuItem(
                        icon: Icons.account_balance_outlined,
                        label: AppStrings.bankAccount,
                        color: AppColors.success,
                        onTap: () {}),
                    _MenuItem(
                        icon: Icons.shield_outlined,
                        label: 'KYC Verification',
                        color: AppColors.accent,
                        badge: user.isKycVerified ? null : 'Pending',
                        onTap: () => context.push(AppRoutes.kyc)),
                  ],
                ).animate().slideY(begin: 0.2, delay: 100.ms).fadeIn(delay: 100.ms),

                SizedBox(height: AppSpacing.base.h),

                _MenuGroup(
                  title: 'Features',
                  items: [
                    _MenuItem(
                        icon: Icons.card_giftcard_rounded,
                        label: AppStrings.rewards,
                        color: const Color(0xFF8B5CF6),
                        badge: '${user.rewardPoints} pts',
                        onTap: () => context.push(AppRoutes.rewards)),
                    _MenuItem(
                        icon: Icons.share_rounded,
                        label: AppStrings.referEarn,
                        color: AppColors.info,
                        onTap: () => context.push(AppRoutes.referral)),
                    _MenuItem(
                        icon: Icons.rotate_right_rounded,
                        label: AppStrings.roundUpSavings,
                        color: AppColors.primary,
                        onTap: () => context.push(AppRoutes.roundup)),
                  ],
                ).animate().slideY(begin: 0.2, delay: 200.ms).fadeIn(delay: 200.ms),

                SizedBox(height: AppSpacing.base.h),

                _MenuGroup(
                  title: 'Support',
                  items: [
                    _MenuItem(
                        icon: Icons.settings_outlined,
                        label: AppStrings.settings,
                        color: AppColors.textSecondary,
                        onTap: () => context.push(AppRoutes.settings)),
                    _MenuItem(
                        icon: Icons.help_outline_rounded,
                        label: AppStrings.helpSupport,
                        color: AppColors.info,
                        onTap: () => context.push(AppRoutes.help)),
                    _MenuItem(
                        icon: Icons.logout_rounded,
                        label: 'Logout',
                        color: AppColors.error,
                        onTap: () => context.go(AppRoutes.login)),
                  ],
                ).animate().slideY(begin: 0.2, delay: 300.ms).fadeIn(delay: 300.ms),

                SizedBox(height: AppSpacing.xxl.h),

                Center(
                  child: Text(
                    'SafeLock v1.0.0',
                    style: AppTextStyles.caption,
                  ),
                ),
                SizedBox(height: AppSpacing.xl.h),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  const _StatItem(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: AppTextStyles.amountSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
        SizedBox(height: 2.h),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }
}

class _MenuGroup extends StatelessWidget {
  final String title;
  final List<_MenuItem> items;
  const _MenuGroup({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: 8.h),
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
            children: items.asMap().entries.map((e) {
              final isLast = e.key == items.length - 1;
              return Column(
                children: [
                  e.value,
                  if (!isLast)
                    Divider(
                        height: 1,
                        indent: 58.w,
                        color: AppColors.divider),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final String? badge;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.label,
    required this.color,
    this.badge,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 38.w,
        height: 38.w,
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
          if (badge != null) ...[
            Container(
              padding:
                  EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius:
                    BorderRadius.circular(AppSpacing.radiusRound.r),
              ),
              child: Text(
                badge!,
                style: AppTextStyles.caption
                    .copyWith(color: color, fontWeight: FontWeight.w600),
              ),
            ),
            SizedBox(width: 6.w),
          ],
          Icon(Icons.arrow_forward_ios_rounded,
              size: 14.sp, color: AppColors.textTertiary),
        ],
      ),
    );
  }
}
