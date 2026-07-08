// lib/features/withdrawals/withdraw_requests_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../dummy_data/admin_dummy_data.dart';
import '../../../core/utils/formatters.dart';
import '../../../models/transaction_model.dart';

class WithdrawRequestsScreen extends StatefulWidget {
  const WithdrawRequestsScreen({super.key});

  @override
  State<WithdrawRequestsScreen> createState() => _WithdrawRequestsScreenState();
}

class _WithdrawRequestsScreenState extends State<WithdrawRequestsScreen> {
  final List<TransactionModel> _requests = AdminDummyData.transactions
      .where((tx) => tx.type == TransactionType.withdrawal)
      .toList();
  final Map<String, TextEditingController> _reasonControllers = {};

  @override
  void initState() {
    super.initState();
    for (var req in _requests) {
      _reasonControllers[req.id] = TextEditingController();
    }
  }

  @override
  void dispose() {
    for (var controller in _reasonControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _onApprove(TransactionModel request) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('✅ Withdrawal of ${AppFormatters.currency(request.amount)} by ${request.userName} approved.'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  void _onReject(TransactionModel request) {
    final reason = _reasonControllers[request.id]?.text ?? '';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('❌ Withdrawal rejected. Reason: ${reason.isEmpty ? "None" : reason}'),
        backgroundColor: AppColors.error,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pendingRequests = _requests.where((r) => r.status == TransactionStatus.pending).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: pendingRequests.isEmpty
          ? Center(child: Text('No pending withdraw requests.', style: AppTextStyles.bodyMedium))
          : ListView.builder(
              padding: EdgeInsets.all(AppSpacing.screenPadding.r),
              itemCount: pendingRequests.length,
              itemBuilder: (context, index) {
                final req = pendingRequests[index];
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
                            Text(req.userName, style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold)),
                            Text(
                              AppFormatters.currency(req.amount),
                              style: AppTextStyles.amountSmall.copyWith(color: AppColors.error, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        SizedBox(height: 4.h),
                        Text('Bank Method: ${req.paymentMethod} • Ref: ${req.id}', style: AppTextStyles.caption),
                        SizedBox(height: 12.h),

                        // Reason / Penalty Notes
                        Text('Reason / Penalty Details', style: AppTextStyles.titleSmall.copyWith(fontSize: 12.sp)),
                        SizedBox(height: 6.h),
                        TextField(
                          controller: _reasonControllers[req.id],
                          style: AppTextStyles.bodySmall,
                          decoration: InputDecoration(
                            hintText: 'Enter reason or penalty notes (optional)',
                            hintStyle: AppTextStyles.caption.copyWith(fontSize: 11.sp),
                            filled: true,
                            fillColor: AppColors.background,
                            contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(AppSpacing.radiusSm.r),
                              borderSide: const BorderSide(color: AppColors.border),
                            ),
                          ),
                        ),

                        SizedBox(height: 16.h),

                        // Action Buttons Row
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () => _onApprove(req),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.success,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                                  elevation: 0,
                                ),
                                child: Text('Approve', style: AppTextStyles.labelMedium.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () => _onReject(req),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.error,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                                  elevation: 0,
                                ),
                                child: Text('Reject', style: AppTextStyles.labelMedium.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ).animate().fadeIn(duration: 300.ms, delay: Duration(milliseconds: 50 * index));
              },
            ),
    );
  }
}
