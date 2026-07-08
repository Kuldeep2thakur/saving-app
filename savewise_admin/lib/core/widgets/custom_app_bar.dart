// lib/core/widgets/custom_app_bar.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../constants/app_text_styles.dart';
import '../routes/app_routes.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final List<Widget>? actions;

  const CustomAppBar({
    super.key,
    required this.title,
    this.showBackButton = false,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.surface,
      elevation: 0,
      centerTitle: true,
      titleSpacing: showBackButton ? 0 : AppSpacing.screenPadding.w,
      leading: showBackButton
          ? IconButton(
              icon: Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 20.sp),
              onPressed: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  final location = GoRouterState.of(context).uri.toString();
                  if (location.startsWith(AppRoutes.userDetails)) {
                    context.go(AppRoutes.users);
                  } else {
                    context.go(AppRoutes.dashboard);
                  }
                }
              },
            )
          : IconButton(
              icon: Icon(Icons.menu_rounded, color: AppColors.textPrimary, size: 24.sp),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
      title: Text(
        title,
        style: AppTextStyles.titleLarge.copyWith(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: actions ??
          [
            // Notifications badge
            IconButton(
              icon: Stack(
                children: [
                  Icon(Icons.notifications_outlined, color: AppColors.textPrimary, size: 24.sp),
                  Positioned(
                    right: 2,
                    top: 2,
                    child: Container(
                      width: 8.w,
                      height: 8.w,
                      decoration: const BoxDecoration(
                        color: AppColors.error,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
              onPressed: () => context.push(AppRoutes.notifications),
            ),
            // Profile circle
            Padding(
              padding: EdgeInsets.only(right: AppSpacing.screenPadding.w, left: 8.w),
              child: GestureDetector(
                onTap: () => context.push(AppRoutes.profile),
                child: Container(
                  width: 32.w,
                  height: 32.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.border, width: 1.5),
                    color: AppColors.primaryTeal,
                  ),
                  child: Center(
                    child: Text(
                      'RS',
                      style: AppTextStyles.caption.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(AppSpacing.appBarHeight.h);
}
