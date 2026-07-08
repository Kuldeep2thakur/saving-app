// lib/models/admin_user_model.dart
enum AdminRole { superAdmin, finance, support, compliance }

class AdminUserModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final AdminRole role;
  final String? profileImage;

  const AdminUserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    this.profileImage,
  });
}
