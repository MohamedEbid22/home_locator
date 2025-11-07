import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/core/constant/color.dart';

class AmenityRow extends StatelessWidget {
  final String amenity;
  final bool leftHas;
  final bool rightHas;
  final bool stripe;
  const AmenityRow({
    super.key,
    required this.amenity,
    required this.leftHas,
    required this.rightHas,
    this.stripe = false,
  });

  @override
  Widget build(BuildContext context) {
    Widget dot(bool has) => Container(
      padding: EdgeInsets.all(6.w),
      decoration: BoxDecoration(
        color:
            has ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Icon(
        has ? Icons.check_circle_rounded : Icons.cancel_rounded,
        color: has ? Colors.green : Colors.red,
        size: 20.sp,
      ),
    );

    return Container(
      color: stripe ? Colors.grey.shade100 : Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              amenity,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.primaryText,
              ),
            ),
          ),
          Expanded(flex: 2, child: Center(child: dot(leftHas))),
          Expanded(flex: 2, child: Center(child: dot(rightHas))),
        ],
      ),
    );
  }
}
