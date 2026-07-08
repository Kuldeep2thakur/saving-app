// lib/models/notification_model.dart

enum NotificationType { goalAchieved, maturityReminder, depositSuccess, withdrawalSuccess, securityAlert, info }

class NotificationModel {
  final String id;
  final String title;
  final String subtitle;
  final NotificationType type;
  final DateTime date;
  final bool isRead;

  const NotificationModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.type,
    required this.date,
    this.isRead = false,
  });

  String get typeIcon {
    switch (type) {
      case NotificationType.goalAchieved:
        return '🎯';
      case NotificationType.maturityReminder:
        return '⏰';
      case NotificationType.depositSuccess:
        return '✅';
      case NotificationType.withdrawalSuccess:
        return '💸';
      case NotificationType.securityAlert:
        return '🔐';
      case NotificationType.info:
        return 'ℹ️';
    }
  }
}
