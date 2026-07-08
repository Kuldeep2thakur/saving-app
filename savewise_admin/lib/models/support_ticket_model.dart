// lib/models/support_ticket_model.dart
enum TicketStatus { open, inProgress, resolved, closed }
enum TicketPriority { low, medium, high, urgent }

class SupportTicketModel {
  final String id;
  final String userId;
  final String userName;
  final String subject;
  final String description;
  final TicketStatus status;
  final TicketPriority priority;
  final String category;
  final DateTime dateCreated;
  final DateTime lastUpdated;

  const SupportTicketModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.subject,
    required this.description,
    required this.status,
    required this.priority,
    required this.category,
    required this.dateCreated,
    required this.lastUpdated,
  });
}
