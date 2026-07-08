// lib/models/user_model.dart

class UserModel {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String? avatarUrl;
  final bool isKycVerified;
  final DateTime joinedAt;
  final int rewardPoints;

  const UserModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    this.avatarUrl,
    this.isKycVerified = false,
    required this.joinedAt,
    this.rewardPoints = 0,
  });
}
