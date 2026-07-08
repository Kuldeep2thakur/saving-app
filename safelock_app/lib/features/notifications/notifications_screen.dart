// lib/features/notifications/notifications_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/widgets/app_app_bar.dart';
import '../../dummy_data/dummy_data.dart';
import '../../models/notification_model.dart';
import '../../core/utils/formatters.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late List<NotificationModel> _notifications =
      List.from(DummyData.notifications);

  int get _unreadCount => _notifications.where((n) => !n.isRead).length;

  Color _typeColor(NotificationType type) {
    switch (type) {
      case NotificationType.goalAchieved:
        return AppColors.primary;
      case NotificationType.maturityReminder:
        return AppColors.accent;
      case NotificationType.depositSuccess:
        return AppColors.success;
      case NotificationType.withdrawalSuccess:
        return AppColors.error;
      case NotificationType.securityAlert:
        return const Color(0xFF8B5CF6);
      case NotificationType.info:
        return AppColors.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppCustomAppBar(
        title: AppStrings.notifications,
        actions: [
          if (_unreadCount > 0)
            TextButton(
              onPressed: () {
                setState(() {
                  _notifications = _notifications
                      .map((n) => NotificationModel(
                            id: n.id,
                            title: n.title,
                            subtitle: n.subtitle,
                            type: n.type,
                            date: n.date,
                            isRead: true,
                          ))
                      .toList();
                });
              },
              child: Text(
                AppStrings.markAllRead,
                style: AppTextStyles.labelLarge
                    .copyWith(color: AppColors.primary),
              ),
            ),
        ],
      ),
      body: _notifications.isEmpty
          ? _EmptyNotifications()
          : Column(
              children: [
                // Unread count badge
                if (_unreadCount > 0)
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.screenPadding.w,
                        vertical: 10.h),
                    color: AppColors.primarySurface,
                    child: Text(
                      '$_unreadCount unread notification${_unreadCount > 1 ? 's' : ''}',
                      style: AppTextStyles.labelMedium
                          .copyWith(color: AppColors.primary),
                    ),
                  ),

                Expanded(
                  child: ListView.separated(
                    padding: EdgeInsets.all(AppSpacing.screenPadding.r),
                    itemCount: _notifications.length,
                    separatorBuilder: (_, __) =>
                        SizedBox(height: AppSpacing.tileGap.h),
                    itemBuilder: (context, i) {
                      final n = _notifications[i];
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _notifications[i] = NotificationModel(
                              id: n.id,
                              title: n.title,
                              subtitle: n.subtitle,
                              type: n.type,
                              date: n.date,
                              isRead: true,
                            );
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: EdgeInsets.all(AppSpacing.base.r),
                          decoration: BoxDecoration(
                            color: n.isRead
                                ? AppColors.surface
                                : AppColors.primarySurface,
                            borderRadius: BorderRadius.circular(
                                AppSpacing.radiusMd.r),
                            border: Border.all(
                              color: n.isRead
                                  ? AppColors.border
                                  : AppColors.primary.withOpacity(0.3),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color:
                                    AppColors.shadowColor.withOpacity(0.05),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Icon
                              Container(
                                width: 44.w,
                                height: 44.w,
                                decoration: BoxDecoration(
                                  color: _typeColor(n.type).withOpacity(0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Text(n.typeIcon,
                                      style: TextStyle(fontSize: 18.sp)),
                                ),
                              ),
                              SizedBox(width: 12.w),
                              // Content
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            n.title,
                                            style: AppTextStyles.titleSmall,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        if (!n.isRead)
                                          Container(
                                            width: 8.w,
                                            height: 8.w,
                                            decoration: const BoxDecoration(
                                              color: AppColors.primary,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                      ],
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      n.subtitle,
                                      style: AppTextStyles.bodySmall,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    SizedBox(height: 6.h),
                                    Text(
                                      AppFormatters.relativeDate(n.date),
                                      style: AppTextStyles.caption,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ).animate().slideX(
                            begin: 0.1,
                            duration: 300.ms,
                            delay: Duration(milliseconds: 50 * i)),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}

class _EmptyNotifications extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('🔔', style: TextStyle(fontSize: 64.sp)),
          SizedBox(height: AppSpacing.base.h),
          Text('All caught up!', style: AppTextStyles.headlineSmall),
          SizedBox(height: 8.h),
          Text('No new notifications', style: AppTextStyles.bodyMedium),
        ],
      ),
    );
  }
}
