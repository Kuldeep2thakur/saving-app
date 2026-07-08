// lib/features/notifications/notifications_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final _messageController = TextEditingController();
  final List<Map<String, dynamic>> _chatMessages = [
    {
      'text': 'New login response received?',
      'isMe': true,
    },
    {
      'text': 'Has user complained and other messages sent to your accounts user chat?',
      'isMe': true,
    },
    {
      'text': 'Hey, short chat',
      'isMe': false,
    },
  ];

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _chatMessages.add({
        'text': text,
        'isMe': true,
      });
    });
    _messageController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 1. Search Bar & Notifications categories
        Container(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding.w, vertical: 12.h),
          color: AppColors.surface,
          child: Column(
            children: [
              // Search Bar
              TextField(
                style: AppTextStyles.bodyMedium,
                decoration: InputDecoration(
                  hintText: 'Search notifications',
                  hintStyle: AppTextStyles.caption,
                  prefixIcon: Icon(Icons.search_rounded, color: AppColors.textTertiary, size: 20.sp),
                  filled: true,
                  fillColor: AppColors.background,
                  contentPadding: EdgeInsets.symmetric(vertical: 10.h),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 12.h),

              // Categories checklist
              _buildCategoryTile(
                icon: Icons.notifications_none_rounded,
                iconColor: AppColors.primaryTeal,
                bgColor: AppColors.primaryTeal.withOpacity(0.08),
                title: 'Poch',
                subtitle: 'Push notification',
              ),
              SizedBox(height: 8.h),
              _buildCategoryTile(
                icon: Icons.campaign_outlined,
                iconColor: AppColors.success,
                bgColor: AppColors.success.withOpacity(0.08),
                title: 'Aunouocement',
                subtitle: 'Offer notifications',
              ),
              SizedBox(height: 8.h),
              _buildCategoryTile(
                icon: Icons.local_offer_outlined,
                iconColor: AppColors.warning,
                bgColor: AppColors.warning.withOpacity(0.08),
                title: 'Offer',
                subtitle: 'Other notifications',
              ),
            ],
          ),
        ),

        // 2. Chat Feed Window
        Expanded(
          child: Container(
            color: AppColors.background,
            child: Column(
              children: [
                SizedBox(height: 16.h),
                // Received Date stamp
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: AppColors.border.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    'Received 12:20',
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 16.h),

                // Chat bubble list
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding.w),
                    itemCount: _chatMessages.length,
                    itemBuilder: (context, index) {
                      final msg = _chatMessages[index];
                      final isMe = msg['isMe'] as bool;
                      return _buildChatBubble(msg['text'] as String, isMe)
                          .animate()
                          .fadeIn(duration: 250.ms)
                          .slideY(begin: 0.1);
                    },
                  ),
                ),

                // 3. Message Input bar
                Container(
                  padding: EdgeInsets.only(
                    left: AppSpacing.screenPadding.w,
                    right: AppSpacing.screenPadding.w,
                    bottom: 12.h,
                    top: 8.h,
                  ),
                  color: AppColors.surface,
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _messageController,
                          style: AppTextStyles.bodyMedium,
                          decoration: InputDecoration(
                            hintText: 'Send a message...',
                            hintStyle: AppTextStyles.caption,
                            filled: true,
                            fillColor: AppColors.background,
                            contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24.r),
                              borderSide: const BorderSide(color: AppColors.border),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      GestureDetector(
                        onTap: _sendMessage,
                        child: Container(
                          width: 40.w,
                          height: 40.w,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: AppColors.premiumTealGradient,
                          ),
                          child: Icon(
                            Icons.send_rounded,
                            color: Colors.white,
                            size: 18.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryTile({
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: bgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 20.sp),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.bold)),
                Text(subtitle, style: AppTextStyles.caption),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: AppColors.textTertiary, size: 20.sp),
        ],
      ),
    );
  }

  Widget _buildChatBubble(String text, bool isMe) {
    if (isMe) {
      return Align(
        alignment: Alignment.centerRight,
        child: Container(
          margin: EdgeInsets.only(bottom: 8.h, left: 40.w),
          padding: EdgeInsets.all(12.r),
          decoration: BoxDecoration(
            color: const Color(0xFF0F5A54), // dark teal green as shown in Figma
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12.r),
              topRight: Radius.circular(12.r),
              bottomLeft: Radius.circular(12.r),
            ),
          ),
          child: Text(
            text,
            style: AppTextStyles.bodyMedium.copyWith(color: Colors.white),
          ),
        ),
      );
    } else {
      return Align(
        alignment: Alignment.centerLeft,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 32.w,
              height: 32.w,
              margin: EdgeInsets.only(right: 8.w),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.border,
              ),
              child: Center(
                child: Text(
                  'U',
                  style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            Expanded(
              child: Container(
                margin: EdgeInsets.only(bottom: 8.h, right: 40.w),
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12.r),
                    topRight: Radius.circular(12.r),
                    bottomRight: Radius.circular(12.r),
                  ),
                  border: Border.all(color: AppColors.border),
                ),
                child: Text(
                  text,
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textPrimary),
                ),
              ),
            ),
          ],
        ),
      );
    }
  }
}
