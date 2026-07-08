// lib/features/support/support_tickets_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../dummy_data/admin_dummy_data.dart';
import '../../../core/utils/formatters.dart';
import '../../../models/support_ticket_model.dart';

class SupportTicketsScreen extends StatefulWidget {
  const SupportTicketsScreen({super.key});

  @override
  State<SupportTicketsScreen> createState() => _SupportTicketsScreenState();
}

class _SupportTicketsScreenState extends State<SupportTicketsScreen> {
  final List<SupportTicketModel> _tickets = AdminDummyData.supportTickets;

  void _onResolveTicket(String ticketId) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('✅ Ticket $ticketId resolved successfully!'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _tickets.isEmpty
          ? Center(child: Text('No support tickets found.', style: AppTextStyles.bodyMedium))
          : ListView.builder(
              padding: EdgeInsets.all(AppSpacing.screenPadding.r),
              itemCount: _tickets.length,
              itemBuilder: (context, index) {
                final ticket = _tickets[index];
                Color priorityColor;
                switch (ticket.priority) {
                  case TicketPriority.urgent:
                    priorityColor = AppColors.error;
                    break;
                  case TicketPriority.high:
                    priorityColor = AppColors.warning;
                    break;
                  case TicketPriority.medium:
                    priorityColor = AppColors.info;
                    break;
                  case TicketPriority.low:
                    priorityColor = AppColors.success;
                    break;
                }

                return Card(
                  margin: EdgeInsets.only(bottom: 14.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
                    side: const BorderSide(color: AppColors.border),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(AppSpacing.base.r),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                              decoration: BoxDecoration(
                                color: priorityColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                              child: Text(
                                ticket.priority.name.toUpperCase(),
                                style: AppTextStyles.overline.copyWith(color: priorityColor, fontSize: 8.sp),
                              ),
                            ),
                            Text('Ref: ${ticket.id}', style: AppTextStyles.caption),
                          ],
                        ),
                        SizedBox(height: 8.h),
                        Text(ticket.subject, style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.bold)),
                        SizedBox(height: 4.h),
                        Text(ticket.description, style: AppTextStyles.bodySmall),
                        const Divider(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Submitted by: ${ticket.userName}', style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.bold)),
                                Text('Category: ${ticket.category} • Created: ${AppFormatters.date(ticket.dateCreated)}', style: AppTextStyles.caption),
                              ],
                            ),
                            ElevatedButton(
                              onPressed: () => _onResolveTicket(ticket.id),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.success,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.r)),
                                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                                elevation: 0,
                              ),
                              child: Text(
                                'Resolve',
                                style: AppTextStyles.caption.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ).animate().slideY(begin: 0.1, delay: Duration(milliseconds: 50 * index)).fadeIn();
              },
            ),
    );
  }
}
