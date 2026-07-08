// lib/core/routes/app_router.dart
import 'package:go_router/go_router.dart';
import 'app_routes.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/auth/login/login_screen.dart';
import '../../features/auth/otp/otp_screen.dart';
import '../../features/dashboard/dashboard_screen.dart';
import '../../features/users/list/users_screen.dart';
import '../../features/users/details/user_details_screen.dart';
import '../../features/transactions/transactions_screen.dart';
import '../../features/deposits/deposits_screen.dart';
import '../../features/withdrawals/withdraw_requests_screen.dart';
import '../../features/goals/goals_screen.dart';
import '../../features/roundup/roundup_analytics_screen.dart';
import '../../features/kyc/kyc_screen.dart';
import '../../features/banks/linked_banks_screen.dart';
import '../../features/notifications/notifications_screen.dart';
import '../../features/reports/reports_screen.dart';
import '../../features/analytics/analytics_screen.dart';
import '../../features/support/support_tickets_screen.dart';
import '../../features/rewards/rewards_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../widgets/main_shell.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: AppRoutes.otp,
      builder: (context, state) {
        final phoneOrEmail = state.extra as String? ?? '';
        return OtpScreen(phoneOrEmail: phoneOrEmail);
      },
    ),
    ShellRoute(
      builder: (context, state, child) => MainShell(child: child),
      routes: [
        GoRoute(
          path: AppRoutes.dashboard,
          builder: (context, state) => const DashboardScreen(),
        ),
        GoRoute(
          path: AppRoutes.users,
          builder: (context, state) => const UsersScreen(),
        ),
        GoRoute(
          path: AppRoutes.userDetails,
          builder: (context, state) {
            final userId = state.extra as String? ?? '';
            return UserDetailsScreen(userId: userId);
          },
        ),
        GoRoute(
          path: AppRoutes.transactions,
          builder: (context, state) => const TransactionsScreen(),
        ),
        GoRoute(
          path: AppRoutes.deposits,
          builder: (context, state) => const DepositsScreen(),
        ),
        GoRoute(
          path: AppRoutes.withdrawals,
          builder: (context, state) => const WithdrawRequestsScreen(),
        ),
        GoRoute(
          path: AppRoutes.goals,
          builder: (context, state) => const GoalsScreen(),
        ),
        GoRoute(
          path: AppRoutes.roundup,
          builder: (context, state) => const RoundUpAnalyticsScreen(),
        ),
        GoRoute(
          path: AppRoutes.kyc,
          builder: (context, state) => const KycScreen(),
        ),
        GoRoute(
          path: AppRoutes.banks,
          builder: (context, state) => const LinkedBanksScreen(),
        ),
        GoRoute(
          path: AppRoutes.notifications,
          builder: (context, state) => const NotificationsScreen(),
        ),
        GoRoute(
          path: AppRoutes.reports,
          builder: (context, state) => const ReportsScreen(),
        ),
        GoRoute(
          path: AppRoutes.analytics,
          builder: (context, state) => const AnalyticsScreen(),
        ),
        GoRoute(
          path: AppRoutes.support,
          builder: (context, state) => const SupportTicketsScreen(),
        ),
        GoRoute(
          path: AppRoutes.rewards,
          builder: (context, state) => const RewardsScreen(),
        ),
        GoRoute(
          path: AppRoutes.profile,
          builder: (context, state) => const ProfileScreen(),
        ),
        GoRoute(
          path: AppRoutes.settings,
          builder: (context, state) => const SettingsScreen(),
        ),
      ],
    ),
  ],
);
