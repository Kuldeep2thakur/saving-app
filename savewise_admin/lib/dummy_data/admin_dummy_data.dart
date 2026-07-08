// lib/dummy_data/admin_dummy_data.dart
import '../models/admin_user_model.dart';
import '../models/user_account_model.dart';
import '../models/transaction_model.dart';
import '../models/kyc_doc_model.dart';
import '../models/support_ticket_model.dart';

class AdminDummyData {
  AdminDummyData._();

  // Active Admin
  static const AdminUserModel currentAdmin = AdminUserModel(
    id: 'a001',
    name: 'Rohit Songe',
    email: 'rohit.songe@savewise.com',
    phone: '+91 98765 43216',
    role: AdminRole.superAdmin,
  );

  // Users Account List
  static final List<UserAccountModel> users = [
    UserAccountModel(
      id: 'u001',
      name: 'Nitin Name',
      phone: '+91 90123 45678',
      email: 'nitin@example.com',
      savingsBalance: 1635.50,
      lockedBalance: 1583.00,
      kycStatus: KycStatus.verified,
      accountStatus: AccountStatus.active,
      createdAt: DateTime(2024, 1, 15),
    ),
    UserAccountModel(
      id: 'u002',
      name: 'Neha Nangan',
      phone: '+91 91234 56789',
      email: 'neha@example.com',
      savingsBalance: 1220.50,
      lockedBalance: 0.00,
      kycStatus: KycStatus.pending,
      accountStatus: AccountStatus.active,
      createdAt: DateTime(2024, 3, 10),
    ),
    UserAccountModel(
      id: 'u003',
      name: 'Jatin Jangid',
      phone: '+91 92345 67890',
      email: 'jatin@example.com',
      savingsBalance: 450.00,
      lockedBalance: 1000.00,
      kycStatus: KycStatus.verified,
      accountStatus: AccountStatus.suspended,
      createdAt: DateTime(2024, 2, 20),
    ),
    UserAccountModel(
      id: 'u004',
      name: 'Amit Sharma',
      phone: '+91 93456 78901',
      email: 'amit@example.com',
      savingsBalance: 5600.00,
      lockedBalance: 3200.00,
      kycStatus: KycStatus.notSubmitted,
      accountStatus: AccountStatus.active,
      createdAt: DateTime(2024, 5, 5),
    ),
    UserAccountModel(
      id: 'u005',
      name: 'Pooja Patel',
      phone: '+91 94567 89012',
      email: 'pooja@example.com',
      savingsBalance: 8750.25,
      lockedBalance: 12000.00,
      kycStatus: KycStatus.verified,
      accountStatus: AccountStatus.frozen,
      createdAt: DateTime(2023, 12, 1),
    ),
  ];

  // Latest Transactions
  static final List<TransactionModel> transactions = [
    TransactionModel(
      id: 'tx1001',
      userId: 'u001',
      userName: 'Nitin Name',
      amount: 3500.50,
      type: TransactionType.deposit,
      status: TransactionStatus.completed,
      paymentMethod: 'UPI',
      date: DateTime.now().subtract(const Duration(minutes: 15)),
    ),
    TransactionModel(
      id: 'tx1002',
      userId: 'u002',
      userName: 'Neha Nangan',
      amount: 1200.00,
      type: TransactionType.deposit,
      status: TransactionStatus.pending,
      paymentMethod: 'NetBanking',
      date: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    TransactionModel(
      id: 'tx1003',
      userId: 'u003',
      userName: 'Jatin Jangid',
      amount: 500.00,
      type: TransactionType.withdrawal,
      status: TransactionStatus.completed,
      paymentMethod: 'IMPS',
      date: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    TransactionModel(
      id: 'tx1004',
      userId: 'u001',
      userName: 'Nitin Name',
      amount: 35.00,
      type: TransactionType.roundup,
      status: TransactionStatus.completed,
      paymentMethod: 'Card Round-Up',
      date: DateTime.now().subtract(const Duration(hours: 6)),
    ),
    TransactionModel(
      id: 'tx1005',
      userId: 'u005',
      userName: 'Pooja Patel',
      amount: 8500.00,
      type: TransactionType.withdrawal,
      status: TransactionStatus.pending,
      paymentMethod: 'IMPS',
      date: DateTime.now().subtract(const Duration(days: 1)),
    ),
    TransactionModel(
      id: 'tx1006',
      userId: 'u004',
      userName: 'Amit Sharma',
      amount: 1500.00,
      type: TransactionType.deposit,
      status: TransactionStatus.failed,
      paymentMethod: 'UPI',
      date: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
    ),
  ];

  // KYC Submissions Queue
  static final List<KycDocModel> kycSubmissions = [
    KycDocModel(
      id: 'kyc001',
      userId: 'u002',
      userName: 'Neha Nangan',
      panNumber: 'ABCDE1234F',
      panStatus: DocStatus.pending,
      aadhaarNumber: '1234 5678 9012',
      aadhaarStatus: DocStatus.pending,
      selfieUrl: 'https://example.com/selfies/neha.jpg',
      selfieStatus: DocStatus.pending,
      dateSubmitted: DateTime.now().subtract(const Duration(hours: 4)),
    ),
    KycDocModel(
      id: 'kyc002',
      userId: 'u001',
      userName: 'Nitin Name',
      panNumber: 'XYZWP5678Q',
      panStatus: DocStatus.verified,
      aadhaarNumber: '9876 5432 1098',
      aadhaarStatus: DocStatus.verified,
      selfieUrl: 'https://example.com/selfies/nitin.jpg',
      selfieStatus: DocStatus.verified,
      dateSubmitted: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ];

  // Support Tickets List
  static final List<SupportTicketModel> supportTickets = [
    SupportTicketModel(
      id: 'tkt2001',
      userId: 'u001',
      userName: 'Nitin Name',
      subject: 'Unable to withdraw interest',
      description: 'I get an error saying savings locked even though maturity date passed.',
      status: TicketStatus.open,
      priority: TicketPriority.high,
      category: 'Withdrawal',
      dateCreated: DateTime.now().subtract(const Duration(hours: 2)),
      lastUpdated: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    SupportTicketModel(
      id: 'tkt2002',
      userId: 'u002',
      userName: 'Neha Nangan',
      subject: 'KYC pending since 3 days',
      description: 'Submitted my pan and aadhaar card but account is still unverified.',
      status: TicketStatus.inProgress,
      priority: TicketPriority.medium,
      category: 'KYC',
      dateCreated: DateTime.now().subtract(const Duration(days: 2)),
      lastUpdated: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  // System Wide Summary Stats
  static const Map<String, dynamic> summaryStats = {
    'totalUsers': 1393,
    'todayRegistrations': 12,
    'totalSavings': 1635500.00,
    'lockedSavings': 1583000.00,
    'todayDeposits': 1235.50,
    'pendingKyc': 608,
    'pendingWithdrawals': 14,
    'revenue': 84250.00,
    'roundUpCollection': 18530.00,
  };

  // Recent Activity Feed
  static final List<Map<String, String>> recentActivities = [
    {
      'title': 'User Nitin Name deposited ₹3,500.50',
      'subtitle': 'Compliance clearance auto-approved.',
      'time': '15m ago',
    },
    {
      'title': 'New KYC submitted by Neha Nangan',
      'subtitle': 'Awaiting Compliance verification.',
      'time': '4h ago',
    },
    {
      'title': 'Withdraw request of ₹8,500.00 by Pooja Patel',
      'subtitle': 'Awaiting Finance Team approval.',
      'time': '1d ago',
    },
  ];
}
