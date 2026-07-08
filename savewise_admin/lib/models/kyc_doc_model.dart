// lib/models/kyc_doc_model.dart
enum DocStatus { pending, verified, rejected }

class KycDocModel {
  final String id;
  final String userId;
  final String userName;
  final String panNumber;
  final DocStatus panStatus;
  final String aadhaarNumber;
  final DocStatus aadhaarStatus;
  final String selfieUrl;
  final DocStatus selfieStatus;
  final String? rejectionReason;
  final DateTime dateSubmitted;

  const KycDocModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.panNumber,
    required this.panStatus,
    required this.aadhaarNumber,
    required this.aadhaarStatus,
    required this.selfieUrl,
    required this.selfieStatus,
    required this.dateSubmitted,
    this.rejectionReason,
  });
}
