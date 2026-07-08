// lib/models/savings_goal_model.dart
import 'package:flutter/material.dart';

enum GoalStatus { active, locked, matured, paused }

class SavingsGoalModel {
  final String id;
  final String name;
  final String emoji;
  final double targetAmount;
  final double savedAmount;
  final DateTime withdrawalDate;
  final DateTime createdAt;
  final GoalStatus status;
  final Color color;
  final bool isLocked;

  const SavingsGoalModel({
    required this.id,
    required this.name,
    required this.emoji,
    required this.targetAmount,
    required this.savedAmount,
    required this.withdrawalDate,
    required this.createdAt,
    required this.color,
    this.status = GoalStatus.active,
    this.isLocked = false,
  });

  double get progress => (savedAmount / targetAmount).clamp(0.0, 1.0);

  double get remainingAmount => targetAmount - savedAmount;

  int get daysRemaining =>
      withdrawalDate.difference(DateTime.now()).inDays.clamp(0, 9999);

  bool get isCompleted => savedAmount >= targetAmount;

  SavingsGoalModel copyWith({
    String? id,
    String? name,
    String? emoji,
    double? targetAmount,
    double? savedAmount,
    DateTime? withdrawalDate,
    DateTime? createdAt,
    GoalStatus? status,
    Color? color,
    bool? isLocked,
  }) {
    return SavingsGoalModel(
      id: id ?? this.id,
      name: name ?? this.name,
      emoji: emoji ?? this.emoji,
      targetAmount: targetAmount ?? this.targetAmount,
      savedAmount: savedAmount ?? this.savedAmount,
      withdrawalDate: withdrawalDate ?? this.withdrawalDate,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      color: color ?? this.color,
      isLocked: isLocked ?? this.isLocked,
    );
  }
}
