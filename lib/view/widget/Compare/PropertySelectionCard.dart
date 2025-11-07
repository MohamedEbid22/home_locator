import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/core/constant/DottedBorderPainter.dart';
import 'package:home_locator/core/constant/color.dart';
import 'package:home_locator/data/model/property_model.dart';
import 'package:home_locator/view/screen/ComparePage.dart';
import 'package:home_locator/view/widget/Properties/CurrencyChip.dart'
    show CurrencyChip;
import 'package:intl/intl.dart';

extension PropertyStatusX on PropertyStatus {
  static PropertyStatus fromString(String? value) {
    switch (value) {
      case "forSale":
        return PropertyStatus.forSale;
      case "forRent":
        return PropertyStatus.forRent;
      default:
        return PropertyStatus.forSale; // قيمة افتراضية عشان ما يعملش crash
    }
  }
}

class PropertySelectionCard extends StatelessWidget {
  final String title;
  final Color accentColor;
  final PropertyModel? property;
  final VoidCallback onTap;

  const PropertySelectionCard({
    super.key,
    required this.title,
    required this.accentColor,
    required this.property,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isEmpty = property == null;

    return GestureDetector(
      onTap: onTap,
      child: CustomPaint(
        painter:
            isEmpty
                ? DottedBorderPainter(
                  color: const Color.fromARGB(255, 44, 44, 44).withOpacity(0.3),
                  strokeWidth: 1.2,
                  dashLength: 6,
                  gap: 4,
                  radius: 20.r,
                )
                : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: double.infinity,
          height: isEmpty ? 200.h : 300.h,
          decoration: BoxDecoration(
            color: AppColors.bottomNavBackground,
            borderRadius: BorderRadius.circular(20.r),
            border: isEmpty ? null : Border.all(color: accentColor, width: 3),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child:
              isEmpty
                  ? _EmptyState(title: title, accentColor: accentColor)
                  : _SelectedPropertyCard(
                    property: property!,
                    accentColor: accentColor,
                  ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final String title;
  final Color accentColor;
  const _EmptyState({required this.title, required this.accentColor});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.add, size: 36.sp, color: accentColor),
          ),
          SizedBox(height: 12.h),
          Text(
            title,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryText,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            "Tap to select property",
            style: TextStyle(fontSize: 14.sp, color: AppColors.secondaryText),
          ),
        ],
      ),
    );
  }
}

class _SelectedPropertyCard extends StatelessWidget {
  final PropertyModel property;
  final Color accentColor;
  const _SelectedPropertyCard({
    required this.property,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: SingleChildScrollView(
        // 👈 إضافة لتفادي الـ overflow
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // image
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
              child: Image.network(
                property.coverImage!.url,
                height: 150.h,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder:
                    (_, __, ___) => Container(
                      height: 150.h,
                      color: Colors.grey[300],
                      child: const Icon(
                        Icons.broken_image,
                        size: 40,
                        color: Colors.white,
                      ),
                    ),
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    height: 150.h,
                    color: Colors.grey[200],
                    child: const Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  );
                },
              ),
            ),

            // details
            Padding(
              padding: EdgeInsets.all(16.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // name + status
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          property.title,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp,
                            color: AppColors.primaryText,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 6.h),
                  // location
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 14.sp,
                        color: AppColors.iconColor,
                      ),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: Text(
                          property.location.formattedAddress.toString(),
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: AppColors.secondaryText,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  // specs
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _spec(Icons.bed, "${property.bedrooms}", "Beds"),
                      _spec(Icons.bathtub, "${property.bathrooms}", "Baths"),
                      _spec(
                        Icons.square_foot,
                        property.squareMeter.toString() + " m²",
                        "Area",
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        NumberFormat("#,###").format(property.price),
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryColor,
                        ),
                      ),

                      CurrencyChip(code: "EGP"),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _spec(IconData icon, String value, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14.sp, color: AppColors.secondaryText),
        SizedBox(width: 4.w),
        Text(
          "$label: ",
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
