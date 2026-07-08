// lib/features/splash/splash_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/routes/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    _navigate();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(milliseconds: 2800));
    if (mounted) context.go(AppRoutes.onboarding);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.splashGradient),
        child: Stack(
          children: [
            // Background decorative circles
            Positioned(
              top: -80.h,
              right: -80.w,
              child: _decorativeCircle(240.w, Colors.white.withOpacity(0.05)),
            ),
            Positioned(
              bottom: -100.h,
              left: -100.w,
              child: _decorativeCircle(280.w, Colors.white.withOpacity(0.05)),
            ),
            Positioned(
              top: 160.h,
              left: -60.w,
              child: _decorativeCircle(160.w, Colors.white.withOpacity(0.04)),
            ),

            // Main content
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Shield logo
                  Container(
                    width: 100.w,
                    height: 100.w,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Container(
                        width: 72.w,
                        height: 72.w,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 20,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Icon(
                            Icons.lock_rounded,
                            color: AppColors.primary,
                            size: 36.sp,
                          ),
                        ),
                      ),
                    ),
                  )
                      .animate()
                      .scale(
                          duration: 600.ms,
                          curve: Curves.elasticOut,
                          begin: const Offset(0.5, 0.5))
                      .fadeIn(duration: 400.ms),

                  SizedBox(height: AppSpacing.xl.h),

                  // App name
                  Text(
                    AppStrings.appName,
                    style: AppTextStyles.displayLarge.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1,
                    ),
                  )
                      .animate()
                      .slideY(
                          begin: 0.3,
                          duration: 500.ms,
                          delay: 300.ms,
                          curve: Curves.easeOutCubic)
                      .fadeIn(duration: 400.ms, delay: 300.ms),

                  SizedBox(height: 8.h),

                  Text(
                    AppStrings.tagline,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: Colors.white.withOpacity(0.75),
                    ),
                  )
                      .animate()
                      .slideY(
                          begin: 0.3,
                          duration: 500.ms,
                          delay: 500.ms,
                          curve: Curves.easeOutCubic)
                      .fadeIn(duration: 400.ms, delay: 500.ms),
                ],
              ),
            ),

            // Loading dots at bottom
            Positioned(
              bottom: 60.h,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (i) => Container(
                    margin: EdgeInsets.symmetric(horizontal: 4.w),
                    width: 6.w,
                    height: 6.w,
                    decoration: BoxDecoration(
                      color: Colors.white
                          .withOpacity(i == 0 ? 1.0 : 0.4),
                      shape: BoxShape.circle,
                    ),
                  )
                      .animate(onPlay: (c) => c.repeat())
                      .fadeIn(
                          duration: 400.ms,
                          delay: Duration(milliseconds: 200 * i))
                      .then()
                      .fadeOut(duration: 400.ms),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _decorativeCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
