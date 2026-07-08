// lib/models/transaction_model.dart

enum TransactionType { deposit, withdrawal, roundup, interest, transfer }

class TransactionModel {
  final String id;
  final String goalId;
  final String goalName;
  final double amount;
  final TransactionType type;
  final DateTime date;
  final String? note;
  final bool isCredit;

  const TransactionModel({
    required this.id,
    required this.goalId,
    required this.goalName,
    required this.amount,
    required this.type,
    required this.date,
    this.note,
    required this.isCredit,
  });

  String get typeLabel {
    switch (type) {
      case TransactionType.deposit:
        return 'Deposit';
      case TransactionType.withdrawal:
        return 'Withdrawal';
      case TransactionType.roundup:
        return 'Round-Up';
      case TransactionType.interest:
        return 'Interest';
      case TransactionType.transfer:
        return 'Transfer';
    }
  }
}
