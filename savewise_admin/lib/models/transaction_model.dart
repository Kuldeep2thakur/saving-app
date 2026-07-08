// lib/models/transaction_model.dart
enum TransactionType { deposit, withdrawal, roundup, interest }
enum TransactionStatus { completed, pending, failed, rejected }

class TransactionModel {
  final String id;
  final String userId;
  final String userName;
  final double amount;
  final TransactionType type;
  final TransactionStatus status;
  final String paymentMethod;
  final DateTime date;

  const TransactionModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.amount,
    required this.type,
    required this.status,
    required this.paymentMethod,
    required this.date,
  });
}
