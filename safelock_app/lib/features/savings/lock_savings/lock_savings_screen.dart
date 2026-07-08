// lib/features/savings/lock_savings/lock_savings_screen.dart
import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../dummy_data/dummy_data.dart';
import '../../../core/utils/formatters.dart';

class LockSavingsScreen extends StatefulWidget {
  final String goalId;
  final bool showLockedOnly;
  const LockSavingsScreen({
    super.key,
    required this.goalId,
    this.showLockedOnly = false,
  });

  @override
  State<LockSavingsScreen> createState() => _LockSavingsScreenState();
}

class _LockSavingsScreenState extends State<LockSavingsScreen> {
  bool _isLocked = false;
  Timer? _countdownTimer;
  Duration _remaining = Duration.zero;

  late final goal =
      DummyData.goals.firstWhere((g) => g.id == widget.goalId);

  @override
  void initState() {
    super.initState();
    _remaining = goal.withdrawalDate.difference(DateTime.now());
    _startTimer();
    if (goal.isLocked || widget.showLockedOnly) _isLocked = true;
  }

  void _startTimer() {
    _countdownTimer =
        Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() {
          _remaining = goal.withdrawalDate.difference(DateTime.now());
        });
      }
    });
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  void _onLock() {
    setState(() => _isLocked = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('🔒 Savings locked successfully!'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final days = max(0, _remaining.inDays);
    final hours = max(0, _remaining.inHours % 24);
    final minutes = max(0, _remaining.inMinutes % 60);
    final seconds = max(0, _remaining.inSeconds % 60);

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF021735),
              Color(0xFF0A2E6E),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Back Button (floating for easy exit)
              Positioned(
                top: 8.h,
                left: 8.w,
                child: IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: Container(
                    width: 36.w,
                    height: 36.w,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(10.r),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.1),
                        width: 1,
                      ),
                    ),
                    child: const Icon(Icons.arrow_back_ios_new_rounded,
                        color: Colors.white, size: 16),
                  ),
                ),
              ),

              // Main content
              Positioned.fill(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding.w),
                  child: Column(
                    children: [
                      SizedBox(height: 60.h),

                      // Gorgeous 3D Vault Graphic
                      _VaultLockGraphic(isLocked: _isLocked)
                          .animate()
                          .scale(duration: 600.ms, curve: Curves.easeOutBack)
                          .fadeIn(duration: 400.ms),

                      SizedBox(height: 30.h),

                      // Title
                      Text(
                        _isLocked ? AppStrings.moneyLocked : AppStrings.lockSavings,
                        style: AppTextStyles.headlineLarge.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 28.sp,
                        ),
                      ).animate().slideY(begin: 0.2, delay: 200.ms).fadeIn(delay: 200.ms),

                      SizedBox(height: 12.h),

                      // Subtitle
                      Text(
                        _isLocked
                            ? 'This amount is locked until\n${AppFormatters.date(goal.withdrawalDate)}'
                            : 'Lock this goal to earn high yield\nand prevent early withdrawal.',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 15.sp,
                          height: 1.4,
                        ),
                        textAlign: TextAlign.center,
                      ).animate().fadeIn(delay: 300.ms),

                      SizedBox(height: 40.h),

                      // Content depends on Lock State
                      if (_isLocked) ...[
                        // Countdown Timer cards
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _TimerUnit(value: days, label: 'Days'),
                            SizedBox(width: 10.w),
                            _TimerUnit(value: hours, label: 'Hours'),
                            SizedBox(width: 10.w),
                            _TimerUnit(value: minutes, label: 'Mins'),
                            SizedBox(width: 10.w),
                            _TimerUnit(value: seconds, label: 'Secs'),
                          ],
                        ).animate().slideY(begin: 0.2, delay: 400.ms).fadeIn(delay: 400.ms),

                        const Spacer(),

                        // Bottom Quote
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '“',
                                style: TextStyle(
                                  fontSize: 42.sp,
                                  color: Colors.white.withOpacity(0.2),
                                  fontWeight: FontWeight.bold,
                                  height: 0.8,
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Discipline today,',
                                      style: AppTextStyles.bodyLarge.copyWith(
                                        color: Colors.white.withOpacity(0.9),
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w500,
                                        letterSpacing: 0.5,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      'Freedom tomorrow.',
                                      style: AppTextStyles.bodyLarge.copyWith(
                                        color: Colors.white.withOpacity(0.9),
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w500,
                                        letterSpacing: 0.5,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Text(
                                '”',
                                style: TextStyle(
                                  fontSize: 42.sp,
                                  color: Colors.white.withOpacity(0.2),
                                  fontWeight: FontWeight.bold,
                                  height: 2.2,
                                ),
                              ),
                            ],
                          ),
                        ).animate().fadeIn(delay: 500.ms),

                        SizedBox(height: 40.h),
                      ] else ...[
                        // Goal detail overview card for locking
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(AppSpacing.base.r),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.06),
                            borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
                            border: Border.all(color: Colors.white.withOpacity(0.12)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _InfoItem(
                                  label: 'Goal Name',
                                  value: goal.name,
                                  textColor: Colors.white),
                              Container(
                                  width: 1, height: 40.h, color: Colors.white.withOpacity(0.15)),
                              _InfoItem(
                                  label: 'Amount to Lock',
                                  value: AppFormatters.currency(goal.savedAmount),
                                  textColor: Colors.white),
                            ],
                          ),
                        ).animate().slideY(begin: 0.2, delay: 400.ms).fadeIn(delay: 400.ms),

                        const Spacer(),

                        // Button to lock
                        AppPrimaryButton(
                          label: '🔒 Lock My Savings',
                          onPressed: _onLock,
                        ).animate().slideY(begin: 0.2, delay: 500.ms).fadeIn(delay: 500.ms),

                        SizedBox(height: 40.h),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VaultLockGraphic extends StatelessWidget {
  final bool isLocked;
  const _VaultLockGraphic({required this.isLocked});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280.w,
      height: 220.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // 1. Bottom shadow/platform
          Positioned(
            bottom: 15.h,
            child: Container(
              width: 220.w,
              height: 18.h,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.6),
                    blurRadius: 12,
                    spreadRadius: 2,
                  ),
                ],
                borderRadius: BorderRadius.all(Radius.elliptical(220.w, 18.h)),
              ),
            ),
          ),

          // 2. Left gold coins stack
          Positioned(
            left: 25.w,
            bottom: 22.h,
            child: const _CoinStack(coinCount: 3, reverse: false),
          ),

          // 3. Right gold coins stack
          Positioned(
            right: 25.w,
            bottom: 22.h,
            child: const _CoinStack(coinCount: 4, reverse: true),
          ),

          // 4. Main Vault Body
          Positioned(
            bottom: 25.h,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 170.w,
              height: 170.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFECEFF1),
                    Color(0xFFCFD8DC),
                    Color(0xFF90A4AE),
                    Color(0xFF455A64),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.5),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Outer metallic rim detail
                  Container(
                    margin: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withOpacity(0.4),
                        width: 1.5,
                      ),
                    ),
                  ),

                  // Rivets (bolts) around the rim
                  ...List.generate(8, (index) {
                    final angle = (index * 45) * pi / 180;
                    final radius = 64.w; // position radius
                    return Positioned(
                      left: 85.w + radius * cos(angle) - 4.w,
                      top: 85.w + radius * sin(angle) - 4.w,
                      child: Container(
                        width: 8.w,
                        height: 8.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFFECEFF1),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: 1,
                              offset: const Offset(1, 1),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),

                  // Inner vault circle (blue)
                  Container(
                    margin: EdgeInsets.all(24.w),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: isLocked
                            ? [
                                const Color(0xFF1E88E5),
                                const Color(0xFF0D47A1),
                                const Color(0xFF0A2540),
                              ]
                            : [
                                const Color(0xFF42A5F5),
                                const Color(0xFF1976D2),
                                const Color(0xFF0D47A1),
                              ],
                        radius: 0.85,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.4),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      // Padlock icon
                      child: Icon(
                        isLocked ? Icons.lock_rounded : Icons.lock_open_rounded,
                        color: Colors.white,
                        size: 52.sp,
                        shadows: [
                          Shadow(
                            color: Colors.black.withOpacity(0.3),
                            offset: const Offset(0, 2),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CoinStack extends StatelessWidget {
  final int coinCount;
  final bool reverse;

  const _CoinStack({required this.coinCount, required this.reverse});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 45.w,
      height: 35.h,
      child: Stack(
        children: List.generate(coinCount, (index) {
          final offset = index * 4.h;
          return Positioned(
            bottom: offset,
            left: reverse ? (index * 2.w) : null,
            right: !reverse ? (index * 2.w) : null,
            child: Container(
              width: 32.w,
              height: 8.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.elliptical(32.w, 8.h)),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFFBBF24),
                    Color(0xFFF59E0B),
                    Color(0xFFD97706),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                border: Border.all(
                  color: const Color(0xFFB45309),
                  width: 0.5,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _TimerUnit extends StatelessWidget {
  final int value;
  final String label;

  const _TimerUnit({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 68.w,
      height: 84.h,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: Colors.white.withOpacity(0.12),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value.toString().padLeft(2, '0'),
            style: AppTextStyles.headlineMedium.copyWith(
              color: Colors.white,
              fontSize: 26.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            style: AppTextStyles.caption.copyWith(
              color: Colors.white.withOpacity(0.6),
              fontSize: 11.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final String label;
  final String value;
  final Color textColor;
  const _InfoItem(
      {required this.label, required this.value, required this.textColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: AppTextStyles.caption.copyWith(color: textColor.withOpacity(0.7)),
        ),
        SizedBox(height: 4.h),
        Text(
          value,
          style: AppTextStyles.titleSmall.copyWith(color: textColor),
        ),
      ],
    );
  }
}
