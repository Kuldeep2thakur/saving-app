// lib/dummy_data/dummy_data.dart
import 'package:flutter/material.dart';
import '../models/savings_goal_model.dart';
import '../models/transaction_model.dart';
import '../models/notification_model.dart';
import '../models/user_model.dart';
import '../core/constants/app_colors.dart';

class DummyData {
  DummyData._();

  // ── User ──────────────────────────────────────────────────────────────────
  static final UserModel currentUser = UserModel(
    id: 'u001',
    name: 'Rohit Songe',
    phone: '+91 98765 43216',
    email: 'rohit.songe@example.com',
    isKycVerified: true,
    joinedAt: DateTime(2024, 1, 15),
    rewardPoints: 2450,
  );

  // ── Savings Goals ─────────────────────────────────────────────────────────
  static final List<SavingsGoalModel> goals = [
    SavingsGoalModel(
      id: 'g001',
      name: 'Goa Trip',
      emoji: '✈️',
      targetAmount: 100000,
      savedAmount: 50000,
      withdrawalDate: DateTime(2025, 9, 15),
      createdAt: DateTime(2024, 6, 1),
      color: AppColors.primary,
      status: GoalStatus.active,
    ),
    SavingsGoalModel(
      id: 'g002',
      name: 'New Laptop',
      emoji: '💻',
      targetAmount: 150000,
      savedAmount: 112500,
      withdrawalDate: DateTime(2025, 12, 1),
      createdAt: DateTime(2024, 3, 10),
      color: const Color(0xFF8B5CF6),
      status: GoalStatus.active,
    ),
    SavingsGoalModel(
      id: 'g003',
      name: 'Emergency Fund',
      emoji: '🏥',
      targetAmount: 200000,
      savedAmount: 200000,
      withdrawalDate: DateTime(2024, 12, 31),
      createdAt: DateTime(2023, 12, 1),
      color: AppColors.success,
      status: GoalStatus.matured,
    ),
    SavingsGoalModel(
      id: 'g004',
      name: 'Wedding',
      emoji: '💍',
      targetAmount: 500000,
      savedAmount: 125000,
      withdrawalDate: DateTime(2026, 6, 15),
      createdAt: DateTime(2024, 1, 1),
      color: AppColors.accent,
      status: GoalStatus.active,
    ),
    SavingsGoalModel(
      id: 'g005',
      name: 'Home Loan Down',
      emoji: '🏠',
      targetAmount: 800000,
      savedAmount: 240000,
      withdrawalDate: DateTime(2027, 1, 1),
      createdAt: DateTime(2024, 4, 1),
      color: const Color(0xFF06B6D4),
      status: GoalStatus.locked,
      isLocked: true,
    ),
  ];

  // ── Total Savings ─────────────────────────────────────────────────────────
  static double get totalSaved =>
      goals.fold(0, (sum, g) => sum + g.savedAmount);

  // ── Transactions ──────────────────────────────────────────────────────────
  static final List<TransactionModel> transactions = [
    TransactionModel(
      id: 't001',
      goalId: 'g001',
      goalName: 'Goa Trip',
      amount: 5000,
      type: TransactionType.deposit,
      date: DateTime(2025, 7, 5),
      isCredit: true,
    ),
    TransactionModel(
      id: 't002',
      goalId: 'g002',
      goalName: 'New Laptop',
      amount: 10000,
      type: TransactionType.deposit,
      date: DateTime(2025, 7, 3),
      isCredit: true,
    ),
    TransactionModel(
      id: 't003',
      goalId: 'g001',
      goalName: 'Goa Trip',
      amount: 120,
      type: TransactionType.roundup,
      date: DateTime(2025, 7, 2),
      isCredit: true,
    ),
    TransactionModel(
      id: 't004',
      goalId: 'g003',
      goalName: 'Emergency Fund',
      amount: 15000,
      type: TransactionType.withdrawal,
      date: DateTime(2025, 6, 30),
      isCredit: false,
    ),
    TransactionModel(
      id: 't005',
      goalId: 'g004',
      goalName: 'Wedding',
      amount: 25000,
      type: TransactionType.deposit,
      date: DateTime(2025, 6, 28),
      isCredit: true,
    ),
    TransactionModel(
      id: 't006',
      goalId: 'g001',
      goalName: 'Goa Trip',
      amount: 230,
      type: TransactionType.interest,
      date: DateTime(2025, 6, 25),
      isCredit: true,
    ),
    TransactionModel(
      id: 't007',
      goalId: 'g002',
      goalName: 'New Laptop',
      amount: 8000,
      type: TransactionType.deposit,
      date: DateTime(2025, 6, 20),
      isCredit: true,
    ),
    TransactionModel(
      id: 't008',
      goalId: 'g005',
      goalName: 'Home Loan Down',
      amount: 50000,
      type: TransactionType.deposit,
      date: DateTime(2025, 6, 15),
      isCredit: true,
    ),
  ];

  // ── Monthly Chart Data ────────────────────────────────────────────────────
  static final List<double> monthlySavings = [
    12000,
    18000,
    15000,
    22000,
    19000,
    28000,
    24000,
    31000,
    27000,
    35000,
    32000,
    40000,
  ];

  static const List<String> months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];

  // ── Notifications ─────────────────────────────────────────────────────────
  static final List<NotificationModel> notifications = [
    NotificationModel(
      id: 'n001',
      title: 'Goal Achieved! 🎯',
      subtitle: 'Your Goa Trip goal has reached 50% of its target amount.',
      type: NotificationType.goalAchieved,
      date: DateTime(2025, 7, 5, 10, 30),
      isRead: false,
    ),
    NotificationModel(
      id: 'n002',
      title: 'Deposit Successful',
      subtitle: '₹10,000 deposited to your New Laptop goal. Keep it up!',
      type: NotificationType.depositSuccess,
      date: DateTime(2025, 7, 3, 9, 0),
      isRead: false,
    ),
    NotificationModel(
      id: 'n003',
      title: 'Maturity Reminder ⏰',
      subtitle: 'Your Goa Trip goal matures in 30 days. Plan your withdrawal.',
      type: NotificationType.maturityReminder,
      date: DateTime(2025, 6, 30, 11, 0),
      isRead: true,
    ),
    NotificationModel(
      id: 'n004',
      title: 'Withdrawal Successful',
      subtitle: '₹15,000 withdrawn from Emergency Fund to your bank account.',
      type: NotificationType.withdrawalSuccess,
      date: DateTime(2025, 6, 30, 14, 0),
      isRead: true,
    ),
    NotificationModel(
      id: 'n005',
      title: 'Security Alert 🔐',
      subtitle: 'Your account was accessed from a new device. Not you? Contact us.',
      type: NotificationType.securityAlert,
      date: DateTime(2025, 6, 28, 20, 0),
      isRead: true,
    ),
    NotificationModel(
      id: 'n006',
      title: 'Round-Up Saved ✅',
      subtitle: '₹120 added to Goa Trip via Round-Up savings today.',
      type: NotificationType.depositSuccess,
      date: DateTime(2025, 6, 27, 8, 0),
      isRead: true,
    ),
  ];

  // ── Analytics Data ────────────────────────────────────────────────────────
  static const Map<String, double> goalCompletion = {
    'Goa Trip': 50.0,
    'New Laptop': 75.0,
    'Emergency': 100.0,
    'Wedding': 25.0,
    'Home': 30.0,
  };

  // ── Reward Milestones ─────────────────────────────────────────────────────
  static final List<Map<String, dynamic>> milestones = [
    {
      'title': 'Save ₹10,000',
      'points': '+50 pts',
      'completed': true,
      'date': 'Jan 2024',
    },
    {
      'title': 'Save ₹50,000',
      'points': '+200 pts',
      'completed': true,
      'date': 'Mar 2024',
    },
    {
      'title': 'Save ₹1,00,000',
      'points': '+500 pts',
      'completed': false,
      'date': null,
    },
  ];

  // ── Round-Up Transactions ─────────────────────────────────────────────────
  static final List<Map<String, dynamic>> roundUpTransactions = [
    {'merchant': 'Swiggy', 'original': 247, 'rounded': 250, 'saved': 3},
    {'merchant': 'Uber', 'original': 183, 'rounded': 200, 'saved': 17},
    {'merchant': 'Amazon', 'original': 1762, 'rounded': 1800, 'saved': 38},
    {'merchant': 'Big Bazaar', 'original': 934, 'rounded': 950, 'saved': 16},
    {'merchant': 'Zomato', 'original': 312, 'rounded': 325, 'saved': 13},
  ];
}
