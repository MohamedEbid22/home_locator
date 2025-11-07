import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/core/constant/color.dart';
import 'package:home_locator/view/screen/ComparePage.dart' show PropertyStatus;

class CurrencyChip extends StatelessWidget {
  final String code;
  final PropertyStatus status;
  const CurrencyChip({super.key, required this.code, required this.status});

  @override
  Widget build(BuildContext context) {
    final color =
        status == PropertyStatus.forSale
            ? AppColors.forSale
            : AppColors.forRent;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          Icon(Icons.attach_money, size: 14.sp, color: color),
          Text(
            code,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
