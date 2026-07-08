// lib/features/help/help_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/widgets/app_app_bar.dart';
import '../../core/widgets/app_text_field.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  static const List<Map<String, dynamic>> _categories = [
    {'icon': '💰', 'label': 'Payments'},
    {'icon': '🎯', 'label': 'Goals'},
    {'icon': '🔐', 'label': 'Security'},
    {'icon': '📊', 'label': 'Analytics'},
    {'icon': '🏦', 'label': 'Banking'},
    {'icon': '👤', 'label': 'Account'},
  ];

  static const List<Map<String, String>> _faqs = [
    {
      'q': 'How do I create a savings goal?',
      'a':
          'Tap the + button at the bottom and fill in your goal name, target amount, and maturity date.',
    },
    {
      'q': 'Can I withdraw before maturity?',
      'a':
          'Yes, unless your goal is locked. Locked goals cannot be withdrawn until the maturity date.',
    },
    {
      'q': 'How does Round-Up work?',
      'a':
          'We round up your daily transactions to the nearest ₹10/25/50/100 and save the difference.',
    },
    {
      'q': 'Is my money safe?',
      'a':
          'Yes! All savings are secured with bank-grade encryption and are insured up to ₹5 Lakhs.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppCustomAppBar(title: AppStrings.helpSupport),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: AppSpacing.xl.h),

            // Search
            AppTextField(hint: AppStrings.searchForHelp,
                prefixIcon: const Icon(Icons.search_rounded,
                    color: AppColors.textTertiary))
                .animate().slideY(begin: 0.2).fadeIn(),

            SizedBox(height: AppSpacing.xl.h),

            // Categories
            Text('Categories', style: AppTextStyles.headlineSmall),
            SizedBox(height: AppSpacing.md.h),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 12.h,
                crossAxisSpacing: 12.w,
                childAspectRatio: 1.2,
              ),
              itemCount: _categories.length,
              itemBuilder: (_, i) {
                final cat = _categories[i];
                return GestureDetector(
                  onTap: () {},
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusMd.r),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.shadowColor.withOpacity(0.06),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(cat['icon'] as String,
                            style: TextStyle(fontSize: 28.sp)),
                        SizedBox(height: 6.h),
                        Text(cat['label'] as String,
                            style: AppTextStyles.labelSmall),
                      ],
                    ),
                  ),
                ).animate().scale(
                    duration: 300.ms,
                    delay: Duration(milliseconds: 60 * i),
                    curve: Curves.easeOutBack,
                    begin: const Offset(0.8, 0.8));
              },
            ),

            SizedBox(height: AppSpacing.xl.h),

            // Contact Us
            Text('Contact Us', style: AppTextStyles.headlineSmall),
            SizedBox(height: AppSpacing.md.h),

            _ContactCard(
              icon: Icons.chat_bubble_outline_rounded,
              label: 'Live Chat',
              subtitle: 'Chat with us now',
              color: AppColors.primary,
              onTap: () {},
            ).animate().slideX(begin: 0.1, delay: 100.ms).fadeIn(delay: 100.ms),

            SizedBox(height: 8.h),

            _ContactCard(
              icon: Icons.email_outlined,
              label: 'Email Support',
              subtitle: 'support@safelock.in',
              color: AppColors.success,
              onTap: () {},
            ).animate().slideX(begin: 0.1, delay: 150.ms).fadeIn(delay: 150.ms),

            SizedBox(height: 8.h),

            _ContactCard(
              icon: Icons.phone_outlined,
              label: 'Call Support',
              subtitle: '+91 98765 43216',
              color: AppColors.accent,
              onTap: () {},
            ).animate().slideX(begin: 0.1, delay: 200.ms).fadeIn(delay: 200.ms),

            SizedBox(height: AppSpacing.xl.h),

            // FAQs
            Text('FAQs', style: AppTextStyles.headlineSmall),
            SizedBox(height: AppSpacing.md.h),

            ..._faqs.asMap().entries.map((e) => _FaqTile(
                  question: e.value['q']!,
                  answer: e.value['a']!,
                ).animate().slideY(begin: 0.1, delay: Duration(milliseconds: 50 * e.key))),

            SizedBox(height: AppSpacing.xxl.h),
          ],
        ),
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _ContactCard({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(AppSpacing.base.r),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
          boxShadow: [
            BoxShadow(
                color: AppColors.shadowColor.withOpacity(0.06), blurRadius: 8),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 44.w,
              height: 44.w,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
              ),
              child: Icon(icon, color: color, size: 22.sp),
            ),
            SizedBox(width: 12.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppTextStyles.titleSmall),
                Text(subtitle, style: AppTextStyles.bodySmall),
              ],
            ),
            const Spacer(),
            Icon(Icons.arrow_forward_ios_rounded,
                size: 14, color: AppColors.textTertiary),
          ],
        ),
      ),
    );
  }
}

class _FaqTile extends StatefulWidget {
  final String question;
  final String answer;
  const _FaqTile({required this.question, required this.answer});

  @override
  State<_FaqTile> createState() => _FaqTileState();
}

class _FaqTileState extends State<_FaqTile> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
        boxShadow: [
          BoxShadow(
              color: AppColors.shadowColor.withOpacity(0.05), blurRadius: 6),
        ],
      ),
      child: ExpansionTile(
        title: Text(widget.question, style: AppTextStyles.titleSmall),
        tilePadding:
            EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
        childrenPadding: EdgeInsets.only(
            left: 16.w, right: 16.w, bottom: 12.h),
        iconColor: AppColors.primary,
        collapsedIconColor: AppColors.textTertiary,
        children: [
          Text(widget.answer,
              style: AppTextStyles.bodyMedium
                  .copyWith(color: AppColors.textPrimary)),
        ],
      ),
    );
  }
}
