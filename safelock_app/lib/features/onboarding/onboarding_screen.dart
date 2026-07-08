// lib/features/onboarding/onboarding_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/routes/app_routes.dart';
import '../../core/widgets/app_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const List<_OnboardingPage> _pages = [
    _OnboardingPage(
      title: AppStrings.onboarding1Title,
      description: AppStrings.onboarding1Desc,
      emoji: '🏦',
      bgColor: Color(0xFFE8F4FD),
      accentColor: AppColors.primary,
    ),
    _OnboardingPage(
      title: AppStrings.onboarding2Title,
      description: AppStrings.onboarding2Desc,
      emoji: '📅',
      bgColor: Color(0xFFF0F7FF),
      accentColor: Color(0xFF1976D2),
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNext() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
      );
    } else {
      context.go(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Padding(
              padding: EdgeInsets.only(right: 8.w),
              child: Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: () => context.go(AppRoutes.login),
                  child: Text(
                    AppStrings.skip,
                    style: AppTextStyles.labelLarge
                        .copyWith(color: AppColors.textSecondary),
                  ),
                ),
              ),
            ),

            // Page view
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  return _OnboardingPageView(page: _pages[index]);
                },
              ),
            ),

            // Bottom controls
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenPadding.w,
                  vertical: AppSpacing.xl.h),
              child: Column(
                children: [
                  // Page indicator
                  SmoothPageIndicator(
                    controller: _pageController,
                    count: _pages.length,
                    effect: WormEffect(
                      dotColor: AppColors.border,
                      activeDotColor: AppColors.primary,
                      dotHeight: 8.h,
                      dotWidth: 8.w,
                    ),
                  ),
                  SizedBox(height: AppSpacing.xl.h),

                  // Next / Get Started button
                  AppPrimaryButton(
                    label: _currentPage == _pages.length - 1
                        ? AppStrings.getStarted
                        : AppStrings.next,
                    onPressed: _onNext,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingPageView extends StatelessWidget {
  final _OnboardingPage page;
  const _OnboardingPageView({required this.page});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding.w),
      child: Column(
        children: [
          SizedBox(height: AppSpacing.xxl.h),

          // Illustration area
          Expanded(
            flex: 5,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: page.bgColor,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXxl.r),
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(page.emoji,
                            style: TextStyle(fontSize: 100.sp))
                        .animate()
                        .scale(
                            duration: 600.ms,
                            curve: Curves.elasticOut,
                            begin: const Offset(0.5, 0.5))
                        .fadeIn(duration: 400.ms),
                    SizedBox(height: 16.h),
                    // Decorative coins
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('💰', style: TextStyle(fontSize: 28.sp))
                            .animate(onPlay: (c) => c.repeat(reverse: true))
                            .moveY(
                                begin: 0,
                                end: -8,
                                duration: 1200.ms,
                                curve: Curves.easeInOut),
                        SizedBox(width: 8.w),
                        Text('🪙', style: TextStyle(fontSize: 22.sp))
                            .animate(onPlay: (c) => c.repeat(reverse: true))
                            .moveY(
                                begin: 0,
                                end: -12,
                                duration: 1500.ms,
                                curve: Curves.easeInOut),
                        SizedBox(width: 8.w),
                        Text('💰', style: TextStyle(fontSize: 26.sp))
                            .animate(onPlay: (c) => c.repeat(reverse: true))
                            .moveY(
                                begin: 0,
                                end: -6,
                                duration: 1000.ms,
                                curve: Curves.easeInOut),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          SizedBox(height: AppSpacing.xxl.h),

          // Text content
          Expanded(
            flex: 3,
            child: Column(
              children: [
                Text(
                  page.title,
                  style: AppTextStyles.headlineLarge.copyWith(height: 1.3),
                  textAlign: TextAlign.center,
                ).animate().slideY(begin: 0.3, duration: 400.ms).fadeIn(),

                SizedBox(height: AppSpacing.base.h),

                Text(
                  page.description,
                  style: AppTextStyles.bodyMedium,
                  textAlign: TextAlign.center,
                ).animate().slideY(begin: 0.3, duration: 400.ms, delay: 100.ms).fadeIn(delay: 100.ms),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingPage {
  final String title;
  final String description;
  final String emoji;
  final Color bgColor;
  final Color accentColor;

  const _OnboardingPage({
    required this.title,
    required this.description,
    required this.emoji,
    required this.bgColor,
    required this.accentColor,
  });
}
