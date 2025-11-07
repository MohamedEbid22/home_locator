import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/core/constant/color.dart';
import 'package:home_locator/data/model/Area_model.dart';
import 'package:home_locator/view/widget/Areas/AreaHero.dart';
import 'package:home_locator/view/widget/Areas/FeaturesWrap.dart';

class AreaCard extends StatelessWidget {
  final Area area;
  final VoidCallback onTap;

  const AreaCard({super.key, required this.area, required this.onTap});

  @override
  Widget build(BuildContext context) {
    bool isArabic(String text) {
      // نشوف أول حرف هل موجود في يونيكود الحروف العربية
      final arabicRegExp = RegExp(r'^[\u0600-\u06FF]');
      return arabicRegExp.hasMatch(text);
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AreaHero(
              imagePath: area.imageUrl,
              growthPercentage: area.growthPercentage,
            ),
            Padding(
              padding: EdgeInsets.all(12.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    area.name,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    textDirection:
                        isArabic(area.name)
                            ? TextDirection.rtl
                            : TextDirection.ltr,
                    textAlign:
                        isArabic(area.name) ? TextAlign.right : TextAlign.left,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    area.description,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.secondaryText,
                    ),
                    textDirection:
                        isArabic(area.description)
                            ? TextDirection.rtl
                            : TextDirection.ltr,
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Icon(
                        Icons.home,
                        size: 14.sp,
                        color: AppColors.secondaryText,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        "${area.propertiesCount} Properties Available",
                        style: TextStyle(fontSize: 12.sp),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  FeaturesWrap(features: area.features, maxItems: 6),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
