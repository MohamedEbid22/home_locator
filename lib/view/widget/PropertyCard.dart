import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/core/constant/color.dart';
import 'package:home_locator/data/model/property_model.dart';
import 'package:home_locator/view/widget/BottomCTA.dart';
import 'package:home_locator/view/widget/ContactButtons.dart';
import 'package:home_locator/view/widget/PropertyImageHeader.dart';
import 'package:home_locator/view/widget/PropertySpecsRow.dart';
import 'package:intl/intl.dart';

class PropertyCard extends StatelessWidget {
  final PropertyModel property;
  final VoidCallback onDetails;

  const PropertyCard({
    super.key,
    required this.property,
    required this.onDetails,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 10.w),
      decoration: BoxDecoration(
        color: AppColors.lightBackground,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 6)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// صورة الهيدر
          PropertyImageHeader(
            imagePath: property.coverImage?.url ?? "",
            badgeText: property.status != null ? "For Sale" : "For Rent",
            city: property.location.formattedAddress.toString(),
          ),

          /// باقي التفاصيل
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    property.title ?? "No Title",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14.sp,
                      color: AppColors.primaryText,
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    property.location.formattedAddress ?? "Unknown",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.secondaryText,
                    ),
                  ),
                  SizedBox(height: 10.h),

                  /// صف المواصفات
                  PropertySpecsRow(
                    beds: property.bedrooms?.toString() ?? "0",
                    baths: property.bathrooms?.toString() ?? "0",
                    area: property.squareMeter.toString(),
                  ),

                  Divider(height: 16.h, color: Colors.grey[300]),

                  /// السعر + أزرار التواصل
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        property.price != null
                            ? NumberFormat('#,###', 'en').format(property.price)
                            : "N/A",
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      ContactButtons(
                        whatsappmassage:
                            "Hi, I'm interested in ${property.title}" +
                            property.coverImage!.url,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          /// زر التفاصيل (ثابت تحت)
          BottomCTA(text: "View Details", onPressed: onDetails),
        ],
      ),
    );
  }
}
