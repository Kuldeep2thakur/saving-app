// lib/core/routes/app_routes.dart
/// Named route paths for GoRouter
class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String otp = '/otp';

  // Main shell
  static const String home = '/home';
  static const String goals = '/goals';
  static const String analytics = '/analytics';
  static const String notifications = '/notifications';
  static const String profile = '/profile';

  // Savings flow
  static const String createGoal = '/create-goal';
  static const String goalDetails = '/goal-details';
  static const String deposit = '/deposit';
  static const String paymentSuccess = '/payment-success';
  static const String withdraw = '/withdraw';
  static const String calendar = '/calendar';
  static const String lockSavings = '/lock-savings';
  static const String savingsHistory = '/savings-history';

  // Features
  static const String roundup = '/roundup';
  static const String rewards = '/rewards';
  static const String settings = '/settings';
  static const String kyc = '/kyc';
  static const String referral = '/referral';
  static const String help = '/help';
  static const String maturitySuccess = '/maturity-success';
}
