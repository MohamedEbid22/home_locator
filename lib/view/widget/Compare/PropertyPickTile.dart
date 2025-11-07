import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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

class PropertyPickTile extends StatelessWidget {
  final PropertyModel property;
  final VoidCallback onTap;
  const PropertyPickTile({
    super.key,
    required this.property,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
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

            Padding(
              padding: EdgeInsets.all(12.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // title + status
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          property.title,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryText,
                          ),
                          overflow: TextOverflow.ellipsis,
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
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: AppColors.secondaryText,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  // specs
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _miniSpec(Icons.bed, "${property.bedrooms}", "Beds"),
                      _miniSpec(
                        Icons.bathtub,
                        "${property.bathrooms}",
                        "Baths",
                      ),
                      _miniSpec(
                        Icons.square_foot,
                        property.squareMeter.toString() + " m²",
                        "Area",
                      ),
                    ],
                  ),
                  SizedBox(height: 14.h),
                  // price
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

  Widget _miniSpec(IconData icon, String value, String label) {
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
