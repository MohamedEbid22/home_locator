import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/core/constant/color.dart';

class ComparisonRow extends StatelessWidget {
  final String label;
  final String left;
  final String right;
  final bool stripe;
  const ComparisonRow({
    super.key,
    required this.label,
    required this.left,
    required this.right,
    this.stripe = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: stripe ? Colors.grey.shade100 : Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.primaryText,
              ),
            ),
          ),
          // الخط العمودي بين label و left
          Container(
            width: 1,
            height: 50.h,
            color: Colors.grey.shade300,
            margin: EdgeInsets.symmetric(horizontal: 10.w),
          ),
          Expanded(
            flex: 2,
            child: Center(
              child: Text(
                left,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primaryColor,
                ),
              ),
            ),
          ),
          // الخط العمودي بين left و right
          Container(
            width: 1,
            height: 50.h,
            color: Colors.grey.shade300,
            margin: EdgeInsets.symmetric(horizontal: 10.w),
          ),
          Expanded(
            flex: 2,
            child: Center(
              child: Text(
                right,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.forSale,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
