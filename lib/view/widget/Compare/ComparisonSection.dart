import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/core/constant/color.dart';

class ComparisonSection extends StatelessWidget {
  final String title;
  final String leftLabel;
  final String rightLabel;
  final List<Widget> rows;
  final bool headerLight;

  const ComparisonSection({
    super.key,
    required this.title,
    required this.leftLabel,
    required this.rightLabel,
    required this.rows,
    this.headerLight = false,
  });

  @override
  Widget build(BuildContext context) {
    final headerBg =
        headerLight
            ? AppColors.lightBackground.withOpacity(0.3)
            : AppColors.primaryColor.withOpacity(0.07);

    return Container(
      margin: EdgeInsets.symmetric(vertical: 12.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.grey.shade300),
        color: Colors.white,
      ),
      child: Column(
        children: [
          // title
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            decoration: BoxDecoration(
              color: AppColors.primaryColor.withOpacity(0.07),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.r),
                topRight: Radius.circular(16.r),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.compare_arrows, color: AppColors.primaryColor),
                SizedBox(width: 10.w),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                ),
              ],
            ),
          ),
          // header row
          Container(
            color: headerBg,
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    "Feature",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryText,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Text(
                      leftLabel,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Text(
                      rightLabel,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.forSale,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // divider تحت الهيدر
          Divider(
            height: 1,
            thickness: 1,
            color: Colors.grey.shade300,
            indent: 0,
            endIndent: 0,
          ),
          // rows مع divider بين كل صف وآخر
          ...rows.map(
            (row) => Column(
              children: [
                row,
                Divider(
                  height: 1,
                  thickness: 1,
                  color: Colors.grey.shade300,
                  indent: 0,
                  endIndent: 0,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
