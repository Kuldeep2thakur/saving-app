// lib/features/kyc/kyc_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../dummy_data/admin_dummy_data.dart';
import '../../../models/kyc_doc_model.dart';

class KycScreen extends StatefulWidget {
  const KycScreen({super.key});

  @override
  State<KycScreen> createState() => _KycScreenState();
}

class _KycScreenState extends State<KycScreen> {
  final List<KycDocModel> _submissions = AdminDummyData.kycSubmissions;

  void _onVerifyDoc(String submissionId, String docType, bool approved) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('KYC $docType ${approved ? "Approved" : "Rejected"} successfully.'),
        backgroundColor: approved ? AppColors.success : AppColors.error,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pendingSubmissions = _submissions.where((s) => s.panStatus == DocStatus.pending).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: pendingSubmissions.isEmpty
          ? Center(child: Text('No pending KYC verifications.', style: AppTextStyles.bodyMedium))
          : ListView.builder(
              padding: EdgeInsets.all(AppSpacing.screenPadding.r),
              itemCount: pendingSubmissions.length,
              itemBuilder: (context, index) {
                final sub = pendingSubmissions[index];
                return Card(
                  margin: EdgeInsets.only(bottom: 16.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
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
                            Text(sub.userName, style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold)),
                            Text('ID: ${sub.id}', style: AppTextStyles.caption),
                          ],
                        ),
                        SizedBox(height: 12.h),

                        // PAN document checklist
                        _buildDocItem(
                          title: 'PAN Document',
                          docNumber: 'PAN Number: ${sub.panNumber}',
                          onApprove: () => _onVerifyDoc(sub.id, 'PAN', true),
                          onReject: () => _onVerifyDoc(sub.id, 'PAN', false),
                        ),
                        const Divider(height: 24),

                        // Aadhaar document checklist
                        _buildDocItem(
                          title: 'Aadhaar Document',
                          docNumber: 'UIDAI Number: ${sub.aadhaarNumber}',
                          onApprove: () => _onVerifyDoc(sub.id, 'Aadhaar', true),
                          onReject: () => _onVerifyDoc(sub.id, 'Aadhaar', false),
                        ),
                        const Divider(height: 24),

                        // Selfie checklist
                        _buildDocItem(
                          title: 'Video Selfie Verification',
                          docNumber: 'Reference Face ID',
                          onApprove: () => _onVerifyDoc(sub.id, 'Selfie', true),
                          onReject: () => _onVerifyDoc(sub.id, 'Selfie', false),
                        ),

                        SizedBox(height: 16.h),
                        SizedBox(
                          width: double.infinity,
                          height: AppSpacing.buttonHeightLg.h,
                          child: ElevatedButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('🎉 Compliance Profile fully approved.'),
                                  backgroundColor: AppColors.success,
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryTeal,
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                            ),
                            child: Text(
                              'Final Verification Approval',
                              style: AppTextStyles.buttonText.copyWith(color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ).animate().slideY(begin: 0.1, delay: Duration(milliseconds: 50 * index)).fadeIn();
              },
            ),
    );
  }

  Widget _buildDocItem({
    required String title,
    required String docNumber,
    required VoidCallback onApprove,
    required VoidCallback onReject,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.bold)),
            Row(
              children: [
                TextButton(
                  onPressed: onApprove,
                  child: Text('Review', style: AppTextStyles.labelMedium.copyWith(color: AppColors.primaryBlue)),
                ),
                SizedBox(width: 4.w),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    color: AppColors.warningLight,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Text('PENDING', style: AppTextStyles.overline.copyWith(color: AppColors.warning, fontSize: 8.sp)),
                ),
              ],
            ),
          ],
        ),
        Text(docNumber, style: AppTextStyles.caption),
      ],
    );
  }
}
