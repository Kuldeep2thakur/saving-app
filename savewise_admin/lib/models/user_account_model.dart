// lib/models/user_account_model.dart
enum KycStatus { pending, verified, rejected, notSubmitted }
enum AccountStatus { active, suspended, frozen }

class UserAccountModel {
  final String id;
  final String name;
  final String phone;
  final String email;
  final double savingsBalance;
  final double lockedBalance;
  final KycStatus kycStatus;
  final AccountStatus accountStatus;
  final String? profileImage;
  final DateTime createdAt;

  const UserAccountModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.savingsBalance,
    required this.lockedBalance,
    required this.kycStatus,
    required this.accountStatus,
    required this.createdAt,
    this.profileImage,
  });
}
