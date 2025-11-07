import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/core/constant/color.dart';
import 'package:home_locator/view/widget/Compare/TypewriterText.dart';

class AIAnalysisCard extends StatefulWidget {
  final String text;
  final Future<void> Function()
  onAskAI; // 👈 نخليها Future علشان نتحكم في الحالة

  const AIAnalysisCard({super.key, required this.text, required this.onAskAI});

  @override
  State<AIAnalysisCard> createState() => _AIAnalysisCardState();
}

class _AIAnalysisCardState extends State<AIAnalysisCard> {
  bool _isLoading = false; // 👈 حالة الزر واللودنج

  Future<void> _handleAskAI() async {
    setState(() => _isLoading = true);
    try {
      await widget.onAskAI(); // 👈 استدعاء دالة الإرسال
    } catch (e) {
      debugPrint("AI error: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20.h),
      padding: EdgeInsets.all(24.r),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primaryColor.withOpacity(0.10),
            AppColors.primaryColor.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.primaryColor.withOpacity(0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: AppColors.primaryColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              Icons.auto_awesome,
              size: 24.sp,
              color: AppColors.primaryColor,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "AI Analysis",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                ),
                Text(
                  "Smart property comparison",
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: AppColors.secondaryText,
                  ),
                ),
                SizedBox(height: 12.h),

                // 👇 عرض النص بالكتابة التدريجية
                Directionality(
                  textDirection: TextDirection.rtl,
                  child:
                      widget.text.isNotEmpty
                          ? TypewriterText(
                            text: widget.text,
                            charDelay: const Duration(milliseconds: 18),
                            renderMarkdown: true,
                            onComplete: () {},
                          )
                          : const SizedBox(),
                ),

                SizedBox(height: 16.h),

                // 👇 هنا التحكم في الزر أو اللودنج
                Align(
                  alignment: Alignment.centerRight,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child:
                        _isLoading
                            ? SizedBox(
                              height: 30.h,
                              width: 30.h,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.8,
                                color: const Color.fromARGB(255, 77, 98, 144),
                              ),
                            )
                            : ElevatedButton.icon(
                              onPressed: _handleAskAI,
                              icon: Icon(Icons.smart_toy, size: 18.sp),
                              label: Text(
                                "Ask AI",
                                style: TextStyle(fontSize: 14.sp),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryColor,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 10.h,
                                ),
                              ),
                            ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
