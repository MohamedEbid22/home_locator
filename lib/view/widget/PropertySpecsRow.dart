import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/core/constant/color.dart';

class PropertySpecsRow extends StatelessWidget {
  final String beds;
  final String baths;
  final String area;

  /// اتجاه العرض: أفقي (Row) أو رأسي (Column)
  final Axis layout;

  /// المسافات بين العناصر في الوضع الرأسي
  final double vGap;

  /// محاذاة العناصر في الوضع الأفقي
  final MainAxisAlignment horizontalAlignment;

  const PropertySpecsRow({
    super.key,
    required this.beds,
    required this.baths,
    required this.area,
    this.layout = Axis.horizontal,
    this.vGap = 6.0,
    this.horizontalAlignment = MainAxisAlignment.spaceBetween,
  });

  /// استدعاء سهل للوضع الأفقي
  const PropertySpecsRow.horizontal({
    super.key,
    required this.beds,
    required this.baths,
    required this.area,
    this.vGap = 6.0,
    this.horizontalAlignment = MainAxisAlignment.spaceBetween,
  }) : layout = Axis.horizontal;

  /// استدعاء سهل للوضع الرأسي
  const PropertySpecsRow.vertical({
    super.key,
    required this.beds,
    required this.baths,
    required this.area,
    this.vGap = 6.0,
    this.horizontalAlignment = MainAxisAlignment.start,
  }) : layout = Axis.vertical;

  @override
  Widget build(BuildContext context) {
    final items = <Widget>[
      _iconText(Icons.bed, "Beds: ", beds.toString()),
      _iconText(Icons.bathtub, "Baths: ", baths.toString()),
      _iconText(Icons.square_foot, "", area + " m²"),
    ];

    if (layout == Axis.horizontal) {
      return Row(mainAxisAlignment: horizontalAlignment, children: items);
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          items[0],
          SizedBox(height: vGap.h),
          items[1],
          SizedBox(height: vGap.h),
          items[2],
        ],
      );
    }
  }

  Widget _iconText(IconData icon, String label, String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14.sp, color: AppColors.secondaryText),
        SizedBox(width: 4.w),
        Text(
          label,
          style: TextStyle(fontSize: 12.sp, color: AppColors.secondaryText),
        ),
        Text(
          value,
          style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
