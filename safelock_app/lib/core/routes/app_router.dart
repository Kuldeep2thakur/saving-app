// lib/core/routes/app_router.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'app_routes.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/auth/login/login_screen.dart';
import '../../features/auth/otp/otp_screen.dart';
import '../../features/dashboard/dashboard_screen.dart';
import '../../features/savings/goals/savings_goals_screen.dart';
import '../../features/savings/create_goal/create_goal_screen.dart';
import '../../features/savings/goal_details/goal_details_screen.dart';
import '../../features/savings/deposit/deposit_screen.dart';
import '../../features/savings/deposit/payment_success_screen.dart';
import '../../features/savings/withdraw/withdraw_screen.dart';
import '../../features/savings/history/savings_history_screen.dart';
import '../../features/savings/lock_savings/lock_savings_screen.dart';
import '../../features/roundup/roundup_screen.dart';
import '../../features/analytics/analytics_screen.dart';
import '../../features/notifications/notifications_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/rewards/rewards_screen.dart';
import '../../features/kyc/kyc_screen.dart';
import '../../features/referral/referral_screen.dart';
import '../../features/help/help_screen.dart';
import '../../features/savings/goal_details/maturity_success_screen.dart';
import '../widgets/bottom_nav_shell.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  debugLogDiagnostics: true,
  routes: [
    // ── Auth flow (no shell) ──────────────────────────────────────────────
    GoRoute(
      path: AppRoutes.splash,
      pageBuilder: (context, state) => _buildPage(const SplashScreen(), state),
    ),
    GoRoute(
      path: AppRoutes.onboarding,
      pageBuilder: (context, state) =>
          _buildPage(const OnboardingScreen(), state),
    ),
    GoRoute(
      path: AppRoutes.login,
      pageBuilder: (context, state) => _buildPage(const LoginScreen(), state),
    ),
    GoRoute(
      path: AppRoutes.otp,
      pageBuilder: (context, state) {
        final phone = state.extra as String? ?? '';
        return _buildPage(OtpScreen(phone: phone), state);
      },
    ),

    // ── Main Shell (Bottom Nav) ───────────────────────────────────────────
    ShellRoute(
      builder: (context, state, child) => BottomNavShell(child: child),
      routes: [
        GoRoute(
          path: AppRoutes.home,
          pageBuilder: (context, state) =>
              _buildPage(const DashboardScreen(), state),
        ),
        GoRoute(
          path: AppRoutes.goals,
          pageBuilder: (context, state) =>
              _buildPage(const SavingsGoalsScreen(), state),
        ),
        GoRoute(
          path: AppRoutes.analytics,
          pageBuilder: (context, state) =>
              _buildPage(const AnalyticsScreen(), state),
        ),
        GoRoute(
          path: AppRoutes.notifications,
          pageBuilder: (context, state) =>
              _buildPage(const NotificationsScreen(), state),
        ),
        GoRoute(
          path: AppRoutes.profile,
          pageBuilder: (context, state) =>
              _buildPage(const ProfileScreen(), state),
        ),
      ],
    ),

    // ── Savings Flow ──────────────────────────────────────────────────────
    GoRoute(
      path: AppRoutes.createGoal,
      pageBuilder: (context, state) =>
          _buildSlideUpPage(const CreateGoalScreen(), state),
    ),
    GoRoute(
      path: AppRoutes.goalDetails,
      pageBuilder: (context, state) {
        final goalId = state.extra as String? ?? 'g001';
        return _buildPage(GoalDetailsScreen(goalId: goalId), state);
      },
    ),
    GoRoute(
      path: AppRoutes.deposit,
      pageBuilder: (context, state) {
        final goalId = state.extra as String? ?? 'g001';
        return _buildSlideUpPage(DepositScreen(goalId: goalId), state);
      },
    ),
    GoRoute(
      path: AppRoutes.paymentSuccess,
      pageBuilder: (context, state) {
        final args = state.extra as Map<String, dynamic>? ?? {};
        return _buildFadePage(PaymentSuccessScreen(args: args), state);
      },
    ),
    GoRoute(
      path: AppRoutes.withdraw,
      pageBuilder: (context, state) {
        final goalId = state.extra as String? ?? 'g001';
        return _buildSlideUpPage(WithdrawScreen(goalId: goalId), state);
      },
    ),
    GoRoute(
      path: AppRoutes.savingsHistory,
      pageBuilder: (context, state) =>
          _buildPage(const SavingsHistoryScreen(), state),
    ),
    GoRoute(
      path: AppRoutes.lockSavings,
      pageBuilder: (context, state) {
        final extra = state.extra;
        final String goalId;
        final bool showLockedOnly;
        if (extra is Map<String, dynamic>) {
          goalId = extra['goalId'] as String? ?? 'g001';
          showLockedOnly = extra['showLockedOnly'] as bool? ?? false;
        } else {
          goalId = extra as String? ?? 'g001';
          showLockedOnly = false;
        }
        return _buildPage(
          LockSavingsScreen(
            goalId: goalId,
            showLockedOnly: showLockedOnly,
          ),
          state,
        );
      },
    ),
    GoRoute(
      path: AppRoutes.maturitySuccess,
      pageBuilder: (context, state) =>
          _buildFadePage(const MaturitySuccessScreen(), state),
    ),

    // ── Features ──────────────────────────────────────────────────────────
    GoRoute(
      path: AppRoutes.roundup,
      pageBuilder: (context, state) => _buildPage(const RoundupScreen(), state),
    ),
    GoRoute(
      path: AppRoutes.rewards,
      pageBuilder: (context, state) => _buildPage(const RewardsScreen(), state),
    ),
    GoRoute(
      path: AppRoutes.settings,
      pageBuilder: (context, state) =>
          _buildPage(const SettingsScreen(), state),
    ),
    GoRoute(
      path: AppRoutes.kyc,
      pageBuilder: (context, state) => _buildPage(const KycScreen(), state),
    ),
    GoRoute(
      path: AppRoutes.referral,
      pageBuilder: (context, state) =>
          _buildPage(const ReferralScreen(), state),
    ),
    GoRoute(
      path: AppRoutes.help,
      pageBuilder: (context, state) => _buildPage(const HelpScreen(), state),
    ),
  ],
);

// ── Page Transition Builders ─────────────────────────────────────────────────

/// Default slide-from-right transition
CustomTransitionPage<void> _buildPage(Widget child, GoRouterState state) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return SlideTransition(
        position: animation.drive(
          Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
              .chain(CurveTween(curve: Curves.easeOutCubic)),
        ),
        child: child,
      );
    },
  );
}

/// Slide from bottom — for modal-like screens
CustomTransitionPage<void> _buildSlideUpPage(
    Widget child, GoRouterState state) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 350),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return SlideTransition(
        position: animation.drive(
          Tween(begin: const Offset(0.0, 1.0), end: Offset.zero)
              .chain(CurveTween(curve: Curves.easeOutCubic)),
        ),
        child: child,
      );
    },
  );
}

/// Fade transition — for success/celebration screens
CustomTransitionPage<void> _buildFadePage(Widget child, GoRouterState state) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 400),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(opacity: animation, child: child);
    },
  );
}
